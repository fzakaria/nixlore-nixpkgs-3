From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: "texlive-bin" fails to build in recent evaluation on Darwin
Date: Sat, 24 Mar 2018 07:14:45 +0000
Message-ID: <37719.c375852563@nixpkgs.nixlore.dev>
In-Reply-To: <37719@nixpkgs.nixlore.dev>
References: <37719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/37719#issuecomment-375852563
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What is the build command? `nix build -f '<nixpkgs>' --no-link texlive.bin` works for me on yesterday's master `a7d1a86bb3a8041c8ee145f8cac58ddf8315c436`
