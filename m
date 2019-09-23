From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Problems with desktop environments copying .desktop files
Date: Mon, 23 Sep 2019 00:48:55 +0000
Message-ID: <11471.c533934394@nixpkgs.nixlore.dev>
In-Reply-To: <11471@nixpkgs.nixlore.dev>
References: <11471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11471#issuecomment-533934394
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Are the absolute paths in *.desktop good for anything? What if we had a hook that converts them to name-only?

We now have a PR that goes the other way! It converts the name-only ones to absolute path: https://github.com/NixOS/nixpkgs/pull/68035
