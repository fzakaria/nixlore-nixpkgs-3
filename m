From: "giogadi" <giogadi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot update nixpkgs channel
Date: Sat, 28 Feb 2015 23:10:11 +0000
Message-ID: <3379.c76555852@nixpkgs.nixlore.dev>
In-Reply-To: <3379@nixpkgs.nixlore.dev>
References: <3379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3379#issuecomment-76555852
X-GitHub-Login: giogadi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm trying to install nix on Ubuntu 12.04. There was an issue with libstdc++ on nix-1.8, so I went back and tried nix-1.7, and now I get this issue. I suspect I'm having the opposite problem: nix-1.7 is trying to use http, but the channel requires https.

Is there a way around this?
