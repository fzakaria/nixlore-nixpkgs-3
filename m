From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Build Failure]: Unable to build in texlive from scratch to a custom NIX_STORE
Date: Mon, 24 Sep 2018 08:27:26 +0000
Message-ID: <47157.c423905541@nixpkgs.nixlore.dev>
In-Reply-To: <47157@nixpkgs.nixlore.dev>
References: <47157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47157#issuecomment-423905541
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for your reply. I'm afraid I am unable to help you in this situation. You're using 17.09 which is past end-of-life, a private fork which may differ from the official repository/channel, and an old kernel that is apparently incompatible with 17.09. Unfortunately I cannot reproduce or investigate issues you encounter in this setup. 

I recommend you upgrade to a supported version of nixpkgs (currently 18.03, but 18.09 will be released end of September), which will also require a newer kernel.
