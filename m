From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gh-ost: update platforms
Date: Thu, 25 Jul 2019 20:13:41 +0000
Message-ID: <65381.r266858910@nixpkgs.nixlore.dev>
In-Reply-To: <65381@nixpkgs.nixlore.dev>
References: <65381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65381#pullrequestreview-266858910
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

`buildGoPackage` actually defaults to `go.meta.platforms` or `lib.platforms.all` so we actually don't even need to set it here.
