From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] polari: unbreak
Date: Thu, 27 Jul 2017 07:24:29 +0000
Message-ID: <27320.c318281352@nixpkgs.nixlore.dev>
In-Reply-To: <27320@nixpkgs.nixlore.dev>
References: <27320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27320#issuecomment-318281352
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Gnome pn Nix doesn't seem to be that actively maintained anymore. These changes look fine to me. 
Please put the `wrap-gapps-hook.sh` in a separate commit though. Did you test other Gnome packages with this change?
