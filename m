From: "arcnmx" <arcnmx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bitwarden_rs 1.9.1: build failure
Date: Sat, 03 Aug 2019 13:31:00 +0000
Message-ID: <65839.c517924913@nixpkgs.nixlore.dev>
In-Reply-To: <65839@nixpkgs.nixlore.dev>
References: <65839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65839#issuecomment-517924913
X-GitHub-Login: arcnmx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> /build/bitwarden_rs-1.9.0-vendor

The unstable channel has been stuck this past week, you'll need to use unstable-small or overrides or something to get 1.9.1 and [the patch](https://github.com/NixOS/nixpkgs/blob/master/pkgs/tools/security/bitwarden_rs/cargo-lock-lettre.patch) I included with the 1.9.1 update (I doubt it will apply cleanly to 1.9.0 but it could be backported/recreated easily enough).
