From: "lightbulbjim" <lightbulbjim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freecad: 0.17 -> 0.18.1
Date: Sat, 20 Apr 2019 23:29:54 +0000
Message-ID: <59923.c485196405@nixpkgs.nixlore.dev>
In-Reply-To: <59923@nixpkgs.nixlore.dev>
References: <59923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59923#issuecomment-485196405
X-GitHub-Login: lightbulbjim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This fails to open a new or existing cad file on non-NixOS (Ubuntu) with this error:

Hmm. I don't have an Ubuntu system to test on, but it does look like the error might have something to do with your video card (I'm guessing Nvidia?). FWIW I'm not seeing the error on my NixOS system with Intel HD 520 graphics.
