From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cracklib "error loading dictionary"
Date: Mon, 04 Mar 2019 05:27:25 +0000
Message-ID: <56179.c469123395@nixpkgs.nixlore.dev>
In-Reply-To: <56179@nixpkgs.nixlore.dev>
References: <56179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56179#issuecomment-469123395
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was just looking at this while upgrading to 2.9.7-- AFAICT we 1)don't generate dictionary using small builtin list 2)don't generate dictionary using the accompanying wordlist ('cracklist-words') which is what I think we should do.

The biggest barrier to submitting a fix is that I'm trying to see how/if this ever worked... :).  If anyone knows or has thoughts, please share! :)
