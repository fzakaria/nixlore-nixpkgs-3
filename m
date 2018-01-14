From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] stdenv: perform checks only when evaluating .drv and .out
Date: Sun, 14 Jan 2018 18:48:02 +0000
Message-ID: <33057.c357532588@nixpkgs.nixlore.dev>
In-Reply-To: <33057@nixpkgs.nixlore.dev>
References: <33057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33057#issuecomment-357532588
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`addPassthru`: OK, let me add a warning for now and remove just before 18.03 branch-off.

> Ah, this kind of `tryEval`. What would be the `foo` for this use case then?

As you write, it depends on the intentions.  `tryEval` is just a way to catch the exceptions and covert them to booleans.
