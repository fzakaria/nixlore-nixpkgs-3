From: "edwtjo" <edwtjo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] New packages: Hunspell dictionaries for English, Spanish, Italian and French.
Date: Sun, 01 Feb 2015 14:01:56 +0000
Message-ID: <5905.c72365831@nixpkgs.nixlore.dev>
In-Reply-To: <5905@nixpkgs.nixlore.dev>
References: <5905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5905#issuecomment-72365831
X-GitHub-Login: edwtjo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, so I took the liberty of committing a refactored version. Also, everybody does things a bit differently. I prefer using local specialised attributes and functions instead of using override. Note though that the ... can be translated into: "there might be other stuff in the set but I don't care". you could add a @anyName or anyName@ in order to name the set. This can for instance be used in conjunction with ...  and override() to manipulate its arguments.

Closed with 886575ec1a51f0756c7929f24183fcef594491f5

Also; Thank you and welcome aboard :)
