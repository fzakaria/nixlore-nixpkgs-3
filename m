From: "globin" <globin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nextcloud: Init
Date: Sun, 19 Aug 2018 10:45:15 +0000
Message-ID: <44839.c414119030@nixpkgs.nixlore.dev>
In-Reply-To: <44839@nixpkgs.nixlore.dev>
References: <44839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44839#issuecomment-414119030
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Most of the functionality is similar, #44994 is a bit cleaner in a few ways:
 * adds nginx location priority in order not have to specify locations in extraConfig
 * adds an autoconfig.php for initial setup

This PR OTOH adds a few more options for caching, I'll try to add them to #44994. Sorry for not seeing this earlier and causing duplicate work.
