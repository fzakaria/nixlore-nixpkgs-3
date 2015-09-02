From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Make polkit optional for a minimal gui system
Date: Wed, 02 Sep 2015 09:02:27 +0000
Message-ID: <8147.c136983261@nixpkgs.nixlore.dev>
In-Reply-To: <8147@nixpkgs.nixlore.dev>
References: <8147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8147#issuecomment-136983261
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm still :-1: on this due to the unnecessary complexity it introduces. It would force every service that uses polkit to consider two different configurations and provides alternatives for either situation. Especially for something security-sensitive, I don't think that's not a good idea.

(Yes, we should also get rid of `security.polkit.enable`.)
