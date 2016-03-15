From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matplotlib: declare missing runtime packages
Date: Tue, 15 Mar 2016 23:00:13 +0000
Message-ID: <13939.c197060727@nixpkgs.nixlore.dev>
In-Reply-To: <13939@nixpkgs.nixlore.dev>
References: <13939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13939#issuecomment-197060727
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's why it does not work for you. Python libraries are not supposed to be installed with `nix-env`.
Instead, use `nix-shell` for your environments. Unfortunately this isn't explained in the manual yet but it should be hopefully soon: https://github.com/NixOS/nixpkgs/pull/13700
