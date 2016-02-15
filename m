From: "leenaars" <leenaars@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] love -> 0.10 added
Date: Mon, 15 Feb 2016 15:10:38 +0000
Message-ID: <12991.c184247542@nixpkgs.nixlore.dev>
In-Reply-To: <12991@nixpkgs.nixlore.dev>
References: <12991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12991#issuecomment-184247542
X-GitHub-Login: leenaars
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jagajaga: removed it, I thought is was "mandatory" to always have a default.nix in a folder.
I by the way also removed love_luajit entry, after grepping through nixpkgs and not finding a single mention. Especially since all current versions _are_ using luajit already...
