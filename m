From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Godot: Packaging a Godot binary and running it only displays a gray window.
Date: Tue, 10 Jan 2017 21:30:58 +0000
Message-ID: <21743.c271704032@nixpkgs.nixlore.dev>
In-Reply-To: <21743@nixpkgs.nixlore.dev>
References: <21743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21743#issuecomment-271704032
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A program inside Steam is run in FHS user environments -- that is, something very resembling Ubuntu 12.04. You can try to run your stand-alone executable with `steam-run` and see if it works.
