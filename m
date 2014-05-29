From: "jwiegley" <jwiegley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Change stdenv on darwin to not set NIX_ENFORCE_PURITY
Date: Thu, 29 May 2014 19:13:53 +0000
Message-ID: <2788.c44572199@nixpkgs.nixlore.dev>
In-Reply-To: <2788@nixpkgs.nixlore.dev>
References: <2788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2788#issuecomment-44572199
X-GitHub-Login: jwiegley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm hesitant to merge this since it will rebuild the world.  Can someone else weigh in and confirm that this is the correct solution until we have purity on Darwin?
