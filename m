From: "knedlsepp" <knedlsepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gdal: Add hdf4 support
Date: Thu, 08 Jun 2017 07:51:26 +0000
Message-ID: <26039.c307027365@nixpkgs.nixlore.dev>
In-Reply-To: <26039@nixpkgs.nixlore.dev>
References: <26039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26039#issuecomment-307027365
X-GitHub-Login: knedlsepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding an "export LD_LIBRARY_PATH=$(pwd)/bin" seemed to help.
