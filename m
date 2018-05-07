From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Remove ~/bin from NixOS path
Date: Mon, 07 May 2018 23:04:17 +0000
Message-ID: <40065.c387233094@nixpkgs.nixlore.dev>
In-Reply-To: <40065@nixpkgs.nixlore.dev>
References: <40065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40065#issuecomment-387233094
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, users can use nix-shell shebangs to add their dependencies to their private scripts which works just as well.

Also removing this is a breakage to users using `~/bin`.
