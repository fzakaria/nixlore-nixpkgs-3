From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sudo nix-channel --update fails on recent unstable-channel
Date: Tue, 05 May 2015 04:31:06 +0000
Message-ID: <7669.c98944873@nixpkgs.nixlore.dev>
In-Reply-To: <7669@nixpkgs.nixlore.dev>
References: <7669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7669#issuecomment-98944873
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, clearing the channel cache is a workaround that would have to be done each time `nix-channel --update` is run.

The actual root cause of the bug is in my comment above: https://github.com/NixOS/nixpkgs/issues/7669#issuecomment-98805298.
