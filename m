From: "viric" <viric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Autocutsel
Date: Mon, 22 Apr 2013 13:46:19 +0000
Message-ID: <474.c16786574@nixpkgs.nixlore.dev>
In-Reply-To: <474@nixpkgs.nixlore.dev>
References: <474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474#issuecomment-16786574
X-GitHub-Login: viric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good, it  builds!
Now it deserves a little cleaning. Proper indentation to 2 spaces, and you can skip the void maintainers; you can either leave it without maintainers, or add yourself to pkgs/lib/maintainers.nix and then become a maintainer for this package. :)

Being a maintainer will allow other people to contact you (you should set up simply the name and the e-mail address), and if hydra builds the package, hydra will tell you by e-mail if it changes its build status from success->failed or vicervesa.
