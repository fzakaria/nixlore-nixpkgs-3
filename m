From: "twhitehead" <twhitehead@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskell: buildTools no longer included in env
Date: Sun, 15 Apr 2018 04:50:32 +0000
Message-ID: <30114.c381379989@nixpkgs.nixlore.dev>
In-Reply-To: <30114@nixpkgs.nixlore.dev>
References: <30114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30114#issuecomment-381379989
X-GitHub-Login: twhitehead
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just ran into this myself.  Would be great if it could be fixed.

I'm happy to submit a pull request with @doshitan suggestion above (just making nativeBuildInputs in env a copy of buildInputs) if that would help.
