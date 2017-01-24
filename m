From: "globin" <globin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ansible2: 2.2.0.0 -> 2.2.1.0
Date: Tue, 24 Jan 2017 10:54:10 +0000
Message-ID: <22056.c274771089@nixpkgs.nixlore.dev>
In-Reply-To: <22056@nixpkgs.nixlore.dev>
References: <22056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22056#issuecomment-274771089
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Python applications should IMHO be referenced from python-packages.nix and then be aliased in all-packages.nix with e.g `ansible = python3Packages.ansible`
