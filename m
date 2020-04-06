From: "mnacamura" <mnacamura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cataclysm-dda: 0.D -> 0.E
Date: Mon, 06 Apr 2020 13:29:51 +0000
Message-ID: <84261.c609795303@nixpkgs.nixlore.dev>
In-Reply-To: <84261@nixpkgs.nixlore.dev>
References: <84261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84261#issuecomment-609795303
X-GitHub-Login: mnacamura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@svenkeidel As a nix user I totally agree with "it is not the nix way". It would be easy to port my bareborn overlay to nixpkgs. I'll try it later.

For packaging mods and for using them, I am concerned about some (many?) mods are distributed in non Unix-friendly ways; via mega.nz, moddb.com, etc. having no permanent link, requiring manual download, and/or file name containing invalid characters for nix store (such as `/` and ` `). In that case one has to manually download them in a web browser and `nix-store --add-fixed sha256 <POSSIBLY_RENAMED_FILE>` one by one. That's tedious.
