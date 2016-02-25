From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add Ruby 2.3.0 package
Date: Thu, 25 Feb 2016 08:21:50 +0000
Message-ID: <12610.c188666473@nixpkgs.nixlore.dev>
In-Reply-To: <12610@nixpkgs.nixlore.dev>
References: <12610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12610#issuecomment-188666473
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using `2.3.0` as the default causes a problem in qtruby. http://hydra.nixos.org/build/32244409/ I found a reference it's supposed to be ruby's fault: https://github.com/ryanmelt/qtbindings/issues/134
