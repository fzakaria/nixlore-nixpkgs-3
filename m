From: "kamilchm" <kamilchm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Declarative management of user environments and config files
Date: Mon, 18 Aug 2014 12:08:43 +0000
Message-ID: <1750.c52483444@nixpkgs.nixlore.dev>
In-Reply-To: <1750@nixpkgs.nixlore.dev>
References: <1750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1750#issuecomment-52483444
X-GitHub-Login: kamilchm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm a Debian user and I want to migrate to NixOS. I tought that I can:
1. Install Nix on my Debian
2. Build my environment configuration in some *.nix file with packages I use
3. Store my configuration in git repo
3. Install fresh NixOS
4. Import my nix configuration from git
5. Build new user environment on NixOS

This issue seems like feature I need.
Or maybe there is some other way that help me do the migration to NixOS?
