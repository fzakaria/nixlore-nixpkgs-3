From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] php: 7.0.28 -> 7.0.29, 7.1.15 -> 7.1.16, 5.6.34 -> 5.6.35
Date: Thu, 05 Apr 2018 08:32:00 +0000
Message-ID: <38195.c378860134@nixpkgs.nixlore.dev>
In-Reply-To: <38195@nixpkgs.nixlore.dev>
References: <38195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38195#issuecomment-378860134
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38195&attempt_id=8cc37084-441f-4526-b311-62977105ceb7)

Attempted: php70, php71, php56

Partial log (click to expand)
```
/nix/store/zw6azgrvlxvmi76q227g8clrjfmm9a3s-php-7.1.16/bin/phpize: interpreter directive changed from "/bin/sh" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/zw6azgrvlxvmi76q227g8clrjfmm9a3s-php-7.1.16...
moving /nix/store/zw6azgrvlxvmi76q227g8clrjfmm9a3s-php-7.1.16/sbin/* to /nix/store/zw6azgrvlxvmi76q227g8clrjfmm9a3s-php-7.1.16/bin
shrinking RPATHs of ELF executables and libraries in /nix/store/zkbw626v53kqaiyvy6siv7k3dn6sr09w-php-7.1.16-dev
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/zkbw626v53kqaiyvy6siv7k3dn6sr09w-php-7.1.16-dev
checking for references to /build in /nix/store/zkbw626v53kqaiyvy6siv7k3dn6sr09w-php-7.1.16-dev...
/nix/store/8qzglprfj3k8942pvjb4ccbbcgqvikng-php-7.0.29
/nix/store/zw6azgrvlxvmi76q227g8clrjfmm9a3s-php-7.1.16
/nix/store/fpcfhmf9v3jvaynl0ggdswf6vnd6pdhj-php-5.6.35
```
