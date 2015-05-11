From: "GuillaumeSeren" <GuillaumeSeren@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sudo nix-channel --update fails on recent unstable-channel
Date: Mon, 11 May 2015 08:52:59 +0000
Message-ID: <7669.c100820765@nixpkgs.nixlore.dev>
In-Reply-To: <7669@nixpkgs.nixlore.dev>
References: <7669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7669#issuecomment-100820765
X-GitHub-Login: GuillaumeSeren
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Got the same issue here, fixed by cleaning the content of '/nix/var/nix/channel-cache/' as mentioned before in this issue.

But the issue back again if you try to 'nix-channel --update'.
