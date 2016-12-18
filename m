From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: IBus: cannot change preferences for input methods
Date: Sun, 18 Dec 2016 21:54:46 +0000
Message-ID: <21180.c267849640@nixpkgs.nixlore.dev>
In-Reply-To: <21180@nixpkgs.nixlore.dev>
References: <21180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21180#issuecomment-267849640
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could you please try running this under `strace` so we can see which files it's trying to modify? I suspect the keys it's trying to modify are in read-only files in the Nix store.
