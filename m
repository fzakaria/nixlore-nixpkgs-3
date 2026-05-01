From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vmTools can't build CentOS RPMs of current Nix for want of sufficiently recent GCC
Date: Fri, 01 May 2026 01:30:23 +0000
Message-ID: <32900.c4357287505@nixpkgs.nixlore.dev>
In-Reply-To: <32900@nixpkgs.nixlore.dev>
References: <32900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32900#issuecomment-4357287505
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No longer applicable: CentOS/RHEL disk images have been removed from `pkgs/build-support/vm/default.nix`; the only RPM target left is current Fedora (42/43), whose GCC is well past anything Nix needs. Closing as stale.
