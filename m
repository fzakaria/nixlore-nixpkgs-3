From: "jlesquembre" <jlesquembre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] super-user-spark: 0.3.2.0 -> 0.4.0.4
Date: Tue, 07 Apr 2020 16:27:32 +0000
Message-ID: <78790.c610488154@nixpkgs.nixlore.dev>
In-Reply-To: <78790@nixpkgs.nixlore.dev>
References: <78790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78790#issuecomment-610488154
X-GitHub-Login: jlesquembre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To test it locally:
```
nix-build "<nixpkgs>" -A super-user-spark
```
We can also use GrahamcOfBorg bot after you push your changes. You can see the output here:
https://logs.nix.ci/?key=nixos/nixpkgs.78790&attempt_id=424e298b-4f41-45a9-a985-aa245aaba5cf

To find that link, go to the checks tab, at the bottom, there is a `View more details on OfBorg` link
