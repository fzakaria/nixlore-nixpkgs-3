From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnome-keyring test failure on staging
Date: Wed, 06 Feb 2019 17:00:05 +0000
Message-ID: <55293.c461101014@nixpkgs.nixlore.dev>
In-Reply-To: <55293@nixpkgs.nixlore.dev>
References: <55293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55293#issuecomment-461101014
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not able to reproduce the exact test failure. The first build I tried failed a test, the second passed. So that should confirm our suspicion that the tests can fail sometimes.

I guess that means they're pretty flaky, and something we should be fixing upstream.

If they cause consistent problems we should just disable them.
