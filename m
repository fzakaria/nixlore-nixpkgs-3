From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] imagemagick: disable ghostscript vector formats
Date: Wed, 22 Aug 2018 10:26:48 +0000
Message-ID: <45457.c414986588@nixpkgs.nixlore.dev>
In-Reply-To: <45457@nixpkgs.nixlore.dev>
References: <45457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45457#issuecomment-414986588
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The policy is in `$out/etc/ImageMagick-6/policy.xml`. Not sure how to override this at runtime.
Sandboxing ghostscript sounds like a better solution. That would catch all other programs accessing gs too.
