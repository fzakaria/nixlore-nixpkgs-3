From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/slim: reintroduce
Date: Tue, 17 Dec 2019 06:05:16 +0000
Message-ID: <75389.c566395791@nixpkgs.nixlore.dev>
In-Reply-To: <75389@nixpkgs.nixlore.dev>
References: <75389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75389#issuecomment-566395791
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Out of scope of this PR.

Porting to the python testing driver is not actually of of scope.
Because this is reintroducing a test, all tests need to be written in python as the perl driver is due for removal and tests are actively being moved over https://github.com/NixOS/nixpkgs/issues/72828.
I have no reason to treat this test like any other test being added.
