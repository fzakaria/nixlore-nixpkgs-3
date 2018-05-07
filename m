From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt5.qtwebkit: Reduce log size to fix hydra build
Date: Mon, 07 May 2018 01:46:25 +0000
Message-ID: <40031.c386935510@nixpkgs.nixlore.dev>
In-Reply-To: <40031@nixpkgs.nixlore.dev>
References: <40031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40031#issuecomment-386935510
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It works! https://hydra.nixos.org/build/73714864

Thanks for working on these. Another one to look into is qtwebengine. I tried to fix it but it ends up trying to get the bundled xcode.
