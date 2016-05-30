From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: The URL mentioned in default.nix when Nix is too old is broken
Date: Mon, 30 May 2016 23:21:25 +0000
Message-ID: <15344.c222565040@nixpkgs.nixlore.dev>
In-Reply-To: <15344@nixpkgs.nixlore.dev>
References: <15344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15344#issuecomment-222565040
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you! I have to say, I'm quite surprised that worked. One possible resolution would be to update the manual to include instructions for finding the current hash from Hydra and following this procedure. The disadvantage of the `curl`-based procedure is that its failures are... opaque.
