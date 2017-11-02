From: "mpickering" <mpickering@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Figure out what to do with our uses of builtins.match before Nix 1.12 is released
Date: Thu, 02 Nov 2017 22:20:53 +0000
Message-ID: <28718.c341575417@nixpkgs.nixlore.dev>
In-Reply-To: <28718@nixpkgs.nixlore.dev>
References: <28718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28718#issuecomment-341575417
X-GitHub-Login: mpickering
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can look at the idris usage of `builtins.match` but how has it changed in version 1.12?

Eventually I think I will refactor that code anyway to not rely on `match` at all.
