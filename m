From: "lukeadams" <lukeadams@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] [WIP] Doxygen Docs for Nixpkgs Internals
Date: Sun, 04 Feb 2018 05:46:18 +0000
Message-ID: <34558.c362882821@nixpkgs.nixlore.dev>
In-Reply-To: <34558@nixpkgs.nixlore.dev>
References: <34558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34558#issuecomment-362882821
X-GitHub-Login: lukeadams
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Fridh I totally agree! Sphinx definitely has a nicer looking theme by default. Doxygen lets you create a custom template, so I was thinking of mimicking the NixOS.org styling. I've got the header on the demo page [here](http://people.tamu.edu/~luke.adams/doxygen-nixpkgs/strings_8nix.html).

@vcunat Sort of a happy accident that it works since Doxygen is in c++ mode. Other modes may work better, although the "best" would be to write a Nix language definition. Glad you like it!
