From: "cmal" <cmal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: LaTeX fonts not found
Date: Tue, 18 Dec 2018 07:11:14 +0000
Message-ID: <38562.c448119517@nixpkgs.nixlore.dev>
In-Reply-To: <38562@nixpkgs.nixlore.dev>
References: <38562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38562#issuecomment-448119517
X-GitHub-Login: cmal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, @robertodr ！ Have you solved this?
I used `nix-env -iA texlive-combined-full` to install TeXLive, and `xelatex` cannot found font, either.
I've asked the tex community but it seems this is a problem only related to nix package.
The question I asked is here:
https://tex.stackexchange.com/questions/466318/fontspec-can-not-find-the-font-file-to-work-on-mac-os?noredirect=1#comment1172143_466318
