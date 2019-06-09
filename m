From: "PyroLagus" <PyroLagus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Remove Voxelands package
Date: Sun, 09 Jun 2019 14:08:08 +0000
Message-ID: <62849.c500214917@nixpkgs.nixlore.dev>
In-Reply-To: <62849@nixpkgs.nixlore.dev>
References: <62849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62849#issuecomment-500214917
X-GitHub-Login: PyroLagus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suppose we could just replace the fetchurl with a fetchgitlab, but the package is going to break eventually anyways when its dependencies become incompatible. And most people are going to want Minetest anyways, which is in the repository.

Either way, I think that URL should be removed as soon as possible. I don't know if it serves malware as well, but it was obviously put up to trick people into visiting it.
