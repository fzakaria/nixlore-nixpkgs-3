From: "aske" <aske@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: OCaml Compiler Versions
Date: Wed, 21 Sep 2016 18:10:47 +0000
Message-ID: <18819.c248695496@nixpkgs.nixlore.dev>
In-Reply-To: <18819@nixpkgs.nixlore.dev>
References: <18819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18819#issuecomment-248695496
X-GitHub-Login: aske
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm all for bumping to 4.02 and removing old clutter.
Will take a look on what to keep a bit later.

Also +1 for switching to `ppx`.

I think we should keep latest 3.12 compiler in case user wants to use some ancient research project or similar and 4.01 for packages that may not work with 4.02+ (are there any?).

For new packages it's probably better to operate under assumption that it will be used with 4.02+ only (btw, will it require a lot of work to switch to 4.03 as a default version?).
