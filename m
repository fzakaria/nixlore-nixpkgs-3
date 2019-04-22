From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: plasma5 test job broken in nixos-unstable
Date: Mon, 22 Apr 2019 21:55:48 +0000
Message-ID: <60036.c485566315@nixpkgs.nixlore.dev>
In-Reply-To: <60036@nixpkgs.nixlore.dev>
References: <60036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60036#issuecomment-485566315
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

9bfb6d535bc672f9be742c5cf1991d453a99b22e would probably fix another problem down the line.

`libssh`'s cmake file is definitely not right (https://github.com/NixOS/nixpkgs/pull/58307#issuecomment-485218238)
