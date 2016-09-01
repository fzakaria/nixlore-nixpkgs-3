From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Migrate to Python 3 as default install
Date: Thu, 01 Sep 2016 15:18:29 +0000
Message-ID: <18185.c244112780@nixpkgs.nixlore.dev>
In-Reply-To: <18185@nixpkgs.nixlore.dev>
References: <18185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18185#issuecomment-244112780
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`pkgs.python = pkgs.python3` instead of `pkgs.python = pkgs.python2`, and likely `pkgs.python3 = pkgs.python35` although we could try 3.6 as well; there aren't going to be many changes from 3.5 to 3.6. This change will impact a lot of packages/services.
