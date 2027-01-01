From: "nipsy" <nipsy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: intel-ocl: fails to build due to src download being unavailable
Date: Fri, 01 Jan 2027 22:52:04 +0000
Message-ID: <473244.c8292909008@nixpkgs.nixlore.dev>
In-Reply-To: <473244@nixpkgs.nixlore.dev>
References: <473244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/473244#issuecomment-8292909008
X-GitHub-Login: nipsy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Similar problem happening now in #610250 for steamcmd.  Changing the user agent doesn't seem like an appropriate solution to this though as archive.org has obviously changed this for a reason.  But I'm also not sure Nix as a whole has the necessary resources or whether it even makes sense to host required build artifacts someplace more under direct control.
