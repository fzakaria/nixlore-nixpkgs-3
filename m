From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] xcbuild: add wrapper
Date: Wed, 19 Oct 2016 22:09:17 +0000
Message-ID: <16540.c254955602@nixpkgs.nixlore.dev>
In-Reply-To: <16540@nixpkgs.nixlore.dev>
References: <16540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16540#issuecomment-254955602
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another thing I've been having issues with:

DERIVED_DATA_DIR needs to be set to the nix build directory. How do I set that up in wrapProgram so it resolves when xcodebuild is called instead of when the wrapper is created?
