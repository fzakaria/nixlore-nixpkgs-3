From: "groxxda" <groxxda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libinput: 1.2.1 -> 1.2.2, propagate udev dependency
Date: Fri, 08 Apr 2016 21:32:16 +0000
Message-ID: <14544.c207613508@nixpkgs.nixlore.dev>
In-Reply-To: <14544@nixpkgs.nixlore.dev>
References: <14544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14544#issuecomment-207613508
X-GitHub-Login: groxxda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Propagating it makes udev available to packages that depend on libinput. Otherwise a package that depends on libinput will also need an explicit dependency to udev.
