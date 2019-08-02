From: "ivan" <ivan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ripgrep-all: init at 0.9.2
Date: Fri, 02 Aug 2019 01:12:14 +0000
Message-ID: <65695.c517510420@nixpkgs.nixlore.dev>
In-Reply-To: <65695@nixpkgs.nixlore.dev>
References: <65695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65695#issuecomment-517510420
X-GitHub-Login: ivan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tested this on x86_64 NixOS and it worked fine.

Should this be in `pkgs/tools/text` like ripgrep, instead of `pkgs/tools/misc`? In the end, it's still searching text.
