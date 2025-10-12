From: "donn" <donn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python: wrapped python packages don't propagate their PYTHONPATH
Date: Sun, 12 Oct 2025 13:12:11 +0000
Message-ID: <23676.c3394383370@nixpkgs.nixlore.dev>
In-Reply-To: <23676@nixpkgs.nixlore.dev>
References: <23676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23676#issuecomment-3394383370
X-GitHub-Login: donn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This continues to be a problem, by the way. Nested Python invocations are a nightmare. I have to write Nix-specific code to propagate `sys.path` as shown above which is not ideal.
