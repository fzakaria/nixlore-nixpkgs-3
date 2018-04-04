From: "johnchildren" <johnchildren@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Oni (react based IDE)
Date: Wed, 04 Apr 2018 08:01:21 +0000
Message-ID: <38231.c378515092@nixpkgs.nixlore.dev>
In-Reply-To: <38231@nixpkgs.nixlore.dev>
References: <38231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38231#issuecomment-378515092
X-GitHub-Login: johnchildren
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, I was attempting to use `yarn2nix` (a function in nixpkgs) to generate an expression for Oni so it could be built as part of nixpkgs, however it broke with an unusual error. I tried to reproduce the error with a minimal case, as I thought it might be something about the `shelljs` node package, but my minimal case worked (which is bad). This means that I do not know how to build Oni currently with nixpkgs but someone else might.
