From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux_rpi: allow modDirVersion override
Date: Sat, 12 Jan 2019 02:08:58 +0000
Message-ID: <53821.c453710698@nixpkgs.nixlore.dev>
In-Reply-To: <53821@nixpkgs.nixlore.dev>
References: <53821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53821#issuecomment-453710698
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`overrideAttrs` results in an error being produced in the configuration, namely `attribute 'overrideAttrs' missing`.
