From: "wizeman" <wizeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nixos: robustness of device mounts
Date: Mon, 07 Apr 2014 13:49:18 +0000
Message-ID: <1858.c39731443@nixpkgs.nixlore.dev>
In-Reply-To: <1858@nixpkgs.nixlore.dev>
References: <1858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1858#issuecomment-39731443
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why wouldn't you be able to boot? Wouldn't using 'dd' to copy a disk preserve the UUID, since it's usually stored in the filesystem's superblock?
