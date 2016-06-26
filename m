From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iTerm2: 2.1.4 -> 3.0.2 and refactoring
Date: Sun, 26 Jun 2016 05:01:58 +0000
Message-ID: <16459.c228584491@nixpkgs.nixlore.dev>
In-Reply-To: <16459@nixpkgs.nixlore.dev>
References: <16459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16459#issuecomment-228584491
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, that looks helpful. There may be issues with incompatibility between the 10.9 and 10.11 SDKs but it's certainly more accessible than what was there previously. The assertion is definitely a good idea to try to make it predictable. It may be a good idea to add an assertion for the SDK version as well.

I've been trying to create a "free" Xcode-compatible SDK in Nix. Basically, I've just taken the bare minimum binaries and tried to trick xcbuild into accepting them. It's having issues accepting the right imports but I'm hoping in the future to get it to use the Nix frameworks. matthewbauer@64f6e2b13b2ca77f39d69e985472fe860de6a798
