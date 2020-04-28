From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ZFS system: non-ZFS filesystems not mounting
Date: Tue, 28 Apr 2020 16:42:03 +0000
Message-ID: <85875.c620723255@nixpkgs.nixlore.dev>
In-Reply-To: <85875@nixpkgs.nixlore.dev>
References: <85875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85875#issuecomment-620723255
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Very odd, especially considering that data2.mount is showing as being started on the rebuild. Is it in the generated `/etc/fstab`? What does `nixos-option -r 'fileSystems."/data2"'` say about the effective settings?
