From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildPackages should not know about the top-level targetPlatform
Date: Wed, 28 Feb 2018 17:56:57 +0000
Message-ID: <35543.c369325757@nixpkgs.nixlore.dev>
In-Reply-To: <35543@nixpkgs.nixlore.dev>
References: <35543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35543#issuecomment-369325757
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right, but I mean the legacy wrapper can add extra things to PATH on top of what the core thing does. So we don't need to break things on the old setup.
