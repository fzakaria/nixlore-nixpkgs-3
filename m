From: "voobscout" <voobscout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: anonscm.debian.org has migrated to salsa.debian.org!
Date: Thu, 03 May 2018 18:12:58 +0000
Message-ID: <39927.c386387631@nixpkgs.nixlore.dev>
In-Reply-To: <39927@nixpkgs.nixlore.dev>
References: <39927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39927#issuecomment-386387631
X-GitHub-Login: voobscout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upon further investigation and after having a chat with nice folks at #debian-devel irc, it has been noted that:

* The move to gitlab has been planned for a few years and was the best-effort deal.
* Maintaining redirects for links compatibility has been deemed unfeasible, with current attempt https://paste.debian.net/1023154 being what it is and anyone being welcome to take a crack at it or have a similar service.

As for nix:

Should it really depend on some web deep-links? There're lots of patches maintained with the nixpkgs as far can be seen, why not just extend this practice to everything?
