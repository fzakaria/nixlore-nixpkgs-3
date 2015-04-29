From: "jraygauthier" <jraygauthier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Updated smartgithg to version `6.5.7`.
Date: Wed, 29 Apr 2015 22:50:15 +0000
Message-ID: <7595.c97608758@nixpkgs.nixlore.dev>
In-Reply-To: <7595@nixpkgs.nixlore.dev>
References: <7595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7595#issuecomment-97608758
X-GitHub-Login: jraygauthier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seem like I've been looking too far :). Had a discussion with one of the software support rep and he pointed out my error: I forgot to look at difference in the url prefix when updating the version. Now
it uses `downloads` instead of `download`. Not sure if it ever worked. The full url should have been:

http://www.syntevo.com/downloads/smartgit/smartgit-generic-6_5_7.tar.gz

I should update the pull request.
