From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GHC panic on darwin when building the static library of packages that depend on packages that link with libc++
Date: Fri, 15 Feb 2019 23:13:31 +0000
Message-ID: <55848.c464241606@nixpkgs.nixlore.dev>
In-Reply-To: <55848@nixpkgs.nixlore.dev>
References: <55848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55848#issuecomment-464241606
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don’t think linker scripts work on apple’s ld64 though.
