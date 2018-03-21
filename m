From: "rprospero" <rprospero@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] sasview: init at 4.1.2
Date: Wed, 21 Mar 2018 13:50:26 +0000
Message-ID: <36852.c374943172@nixpkgs.nixlore.dev>
In-Reply-To: <36852@nixpkgs.nixlore.dev>
References: <36852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36852#issuecomment-374943172
X-GitHub-Login: rprospero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm now using html5lib from python-packages and merely overriding the version.  This has also allowed me to move xhtml2pdf into the python-packages.nix, instead of making it part of sasview.

I've also done just a bit of cleanup as I was manually importing licenses into a couple of the packages for no good reason.
