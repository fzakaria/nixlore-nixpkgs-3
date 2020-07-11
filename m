From: "ivanbrennan" <ivanbrennan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boot.initrd.luks: remove x86_64/i586 AES modules
Date: Sat, 11 Jul 2020 17:45:01 +0000
Message-ID: <85074.c657102007@nixpkgs.nixlore.dev>
In-Reply-To: <85074@nixpkgs.nixlore.dev>
References: <85074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85074#issuecomment-657102007
X-GitHub-Login: ivanbrennan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@fpletz Thanks! The delay was mostly because I was afraid to test this change (with a rebuild and full reboot) on my one (and currently only) machine. I finally did, however, and it worked out fine.
