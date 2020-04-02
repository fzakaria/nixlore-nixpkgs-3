From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Improve callPackage error message!
Date: Thu, 02 Apr 2020 01:33:49 +0000
Message-ID: <79877.c607571152@nixpkgs.nixlore.dev>
In-Reply-To: <79877@nixpkgs.nixlore.dev>
References: <79877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79877#issuecomment-607571152
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I’m also +1 because I think @Infinisil has demonstrated that the change doesn’t hurt evaluation times while improving usability.

Instead of dreaming about how things should be, we should improve them now in the knowledge that we can remove the code in the future when nix itself is ready.
