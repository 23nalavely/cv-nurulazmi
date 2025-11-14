<?php

namespace App\Models;

use CodeIgniter\Model;

class PortofolioModel extends Model
{
    protected $table      = 'portofolio';
    protected $primaryKey = 'id';

    protected $allowedFields = [
        'judul',
        'deskripsi',
        'link',
        'gambar',     // sudah sesuai dengan kolom di DB
        'biodata_id'
    ];

    protected $useTimestamps = false;
}
