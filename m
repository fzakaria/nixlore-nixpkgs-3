From: "madjar" <madjar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] Add support for Rust / Cargo packaging
Date: Wed, 22 Apr 2015 09:03:26 +0000
Message-ID: <7501.c95083203@nixpkgs.nixlore.dev>
In-Reply-To: <7501@nixpkgs.nixlore.dev>
References: <7501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7501#issuecomment-95083203
X-GitHub-Login: madjar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Awesome, thanks for the hard work! There's indeed some very hackish things in there, but that's good enough for now :)

We'll also need to add a paragraph in the documentation about how to package a rust package. I think we should invoke some nixpkgs guru for review, since this is very big.

By the way, what do you think about dropping the rust snapshot after 1.0 is released?
