From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Permission denied when mounting Android device
Date: Thu, 01 Aug 2019 11:14:58 +0000
Message-ID: <65626.c517239500@nixpkgs.nixlore.dev>
In-Reply-To: <65626@nixpkgs.nixlore.dev>
References: <65626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65626#issuecomment-517239500
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Putting `jmtpfs` in `environment.systemPackages` works for me, but when using nix-shell it fails with the same error.
