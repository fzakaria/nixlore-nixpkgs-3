From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "python: pg8000: 1.12.5 -> 1.13.2"
Date: Sun, 03 Nov 2019 15:40:32 +0000
Message-ID: <72721.c549149307@nixpkgs.nixlore.dev>
In-Reply-To: <72721@nixpkgs.nixlore.dev>
References: <72721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72721#issuecomment-549149307
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I read somewhere that the auto-update bot will not touch the files when a filename is a substring of the version. That's in your case if the file was named `1.12.nix` instead of `1_12.nix` the bot would not touch it.
