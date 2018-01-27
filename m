From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] home-assistant: init at 0.62.1
Date: Sat, 27 Jan 2018 00:13:02 +0000
Message-ID: <34188.c360940128@nixpkgs.nixlore.dev>
In-Reply-To: <34188@nixpkgs.nixlore.dev>
References: <34188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34188#issuecomment-360940128
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I managed to enable the tests included with home-assistant. However, I had to disable most component tests for obvious reasons.
As I see it, this is now ready to be merged.
Did anybody have a thorough look at the NixOS module and test? And should the test be included `nixos/release.nix`?
