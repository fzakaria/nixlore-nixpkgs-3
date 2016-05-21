From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Transmission: add support for ports < 1024 (needs systemd >= 229)
Date: Sat, 21 May 2016 23:46:59 +0000
Message-ID: <14227.c220806431@nixpkgs.nixlore.dev>
In-Reply-To: <14227@nixpkgs.nixlore.dev>
References: <14227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14227#issuecomment-220806431
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bjornfor i totally agree that NixOS services should run with as little permissions as possible.

i changed my config: https://github.com/davidak/nixos-config/commit/44e8f0ed40abbf38faababd6eb4a4c5a2045af1d
