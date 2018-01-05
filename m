From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Opera does not starts
Date: Fri, 05 Jan 2018 20:55:50 +0000
Message-ID: <33479.c355663120@nixpkgs.nixlore.dev>
In-Reply-To: <33479@nixpkgs.nixlore.dev>
References: <33479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33479#issuecomment-355663120
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you post the output of `nix-info` (it describes your system so we can help)?

As per the issue template ;) the command to run is this `nix-shell -p nix-info --run "nix-info -m"`

I can't reproduce the problem you're having on unstable, master, or release-17.09.  Information would probably help!
