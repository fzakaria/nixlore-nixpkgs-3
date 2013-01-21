From: "cillianderoiste" <cillianderoiste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Document how to customize modules available to virtualenv
Date: Mon, 21 Jan 2013 11:09:20 +0000
Message-ID: <66.c12493312@nixpkgs.nixlore.dev>
In-Reply-To: <66@nixpkgs.nixlore.dev>
References: <66@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/66#issuecomment-12493312
X-GitHub-Login: cillianderoiste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Perhaps that's the reason it works, because I create the virtualenv after setting PYTHONPATH. I wonder what behavior you get. At any rate, just to be clear, the current situation is ideal for development. I can set up the nix profile to include any available packages, and then use pip, easy_install, buildout to install the rest into this development environment.
