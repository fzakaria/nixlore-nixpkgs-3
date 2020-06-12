From: "RocketPuppy" <RocketPuppy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Squib: Board Game Prototyping DSL in Ruby
Date: Fri, 12 Jun 2020 02:31:27 +0000
Message-ID: <79157.c643030485@nixpkgs.nixlore.dev>
In-Reply-To: <79157@nixpkgs.nixlore.dev>
References: <79157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/79157#issuecomment-643030485
X-GitHub-Login: RocketPuppy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Based on https://github.com/NixOS/nixpkgs/issues/88912 I was able to figure out that all I needed was to have the required libraries in scope. So the solution is pretty simple, just make sure wherever you're going to be running the squib executable or using the ruby library has all of those libraries in scope.
