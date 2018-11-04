From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Haskell generic bash completions break cross-compilation
Date: Sun, 04 Nov 2018 19:12:16 +0000
Message-ID: <49748.c435696949@nixpkgs.nixlore.dev>
In-Reply-To: <49748@nixpkgs.nixlore.dev>
References: <49748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49748#issuecomment-435696949
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think disabling makes the most sense. You could use the native-built one but it might end up being incorrect. For instance one option is only available for one architecture or operating system.
