From: "baracoder" <baracoder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] spring: Fixed compiling and version bump
Date: Tue, 29 May 2018 14:34:00 +0000
Message-ID: <41153.c392799155@nixpkgs.nixlore.dev>
In-Reply-To: <41153@nixpkgs.nixlore.dev>
References: <41153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41153#issuecomment-392799155
X-GitHub-Login: baracoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, why does it fail to build openjdk?
I can build and install it on two machines using
```
nix-env -f /home/bara/src/nixpkgs -i spring
```
