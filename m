From: "cleverca22" <cleverca22@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] teamspeak-client: fix stuck build
Date: Sat, 16 Nov 2019 07:26:48 +0000
Message-ID: <69431.c554612973@nixpkgs.nixlore.dev>
In-Reply-To: <69431@nixpkgs.nixlore.dev>
References: <69431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69431#issuecomment-554612973
X-GitHub-Login: cleverca22
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i suspect its related to a newer `nix-daemon` as well, that supports pty's in the builder

https://github.com/NixOS/nixpkgs/pull/73485 will backport it to 19.09, which was forked while things where broken
