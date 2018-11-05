From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixpkgs.{system,localSystem,crossSystem} *values* are useless
Date: Mon, 05 Nov 2018 11:08:39 +0000
Message-ID: <49765.c435837473@nixpkgs.nixlore.dev>
In-Reply-To: <49765@nixpkgs.nixlore.dev>
References: <49765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49765#issuecomment-435837473
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey coretemp. I too had to look up how to use the cross compilation and I understand your frustration. In particular I find the documentation for the distinction between a system string and { system : string, config : ? } and such lacking.

That said I do appreciate the amount of effort that it takes to work on a such a complicated project. I have been working on some improving some of the glue, like adding `pkgs.nixos`, and I find that the documentation is a significant part of the work. I imagine that the cross compilation is similar in this regard, except much much more involved. Because of its size, I understand that documentation has suffered, but I absolutely agree that it's not done until the documentation is in a good shape.

I am glad to see that you filed an issue, #49510. If there's anything else you think must be improved, please file another issue.
