From: "rileyinman" <rileyinman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] iosevka: 1.4.3 -> 2.3.0
Date: Sun, 22 Sep 2019 18:16:20 +0000
Message-ID: <68820.c533904887@nixpkgs.nixlore.dev>
In-Reply-To: <68820@nixpkgs.nixlore.dev>
References: <68820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68820#issuecomment-533904887
X-GitHub-Login: rileyinman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@hlolli The issue with doing it that way is Iosevka uses dev dependencies to build, so node2nix would have to be run in dev mode on the global nodeModules file. I commented on svanderburg/node2nix#149 about this, but I'm not sure if there's a better way right now.
