From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkRemovedOptionModule: add replacement argument
Date: Thu, 31 Mar 2016 09:38:23 +0000
Message-ID: <14311.c203853571@nixpkgs.nixlore.dev>
In-Reply-To: <14311@nixpkgs.nixlore.dev>
References: <14311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14311#issuecomment-203853571
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don’t see why yet another online dependency is better than directly having the information directly available.

Installation instructions for GnuPG are off-topic for the Nixpkgs git repository. I think it's a great service to our users to provide helpful error messages and hints for proper upgrade paths, etc., but quite a bit of the message you're suggesting is actually unrelated to Nixpks and  NixOS. The bit about re-importing the secret keyring, for instance, is totally unrelated to this option, even. I'm in favor of having this kind of helpful bits available, but the release notes do seem like a better place for this than the NixOS source tree.
