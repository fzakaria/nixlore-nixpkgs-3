From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Support declarative container options in imperative setup
Date: Tue, 03 Sep 2019 04:03:29 +0000
Message-ID: <18355.c527295543@nixpkgs.nixlore.dev>
In-Reply-To: <18355@nixpkgs.nixlore.dev>
References: <18355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18355#issuecomment-527295543
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nix is now, with flakes, going towards splitting code up. Merging everything in nixpkgs isn't the way to go anymore. Containers are, in all likelyhood, better as a separate flake. We can go the other way, and take stuff *out* of nixpkgs.
