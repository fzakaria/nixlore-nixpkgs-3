From: "butterflya" <butterflya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libs: make splitString also split last separator
Date: Mon, 20 Mar 2017 15:18:10 +0000
Message-ID: <23851.c287791872@nixpkgs.nixlore.dev>
In-Reply-To: <23851@nixpkgs.nixlore.dev>
References: <23851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23851#issuecomment-287791872
X-GitHub-Login: butterflya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@zimbatm No, the point I was trying to make is that the Haskell implementation is composed of other functions and is a one liner. The version in Nix is the complete opposite of that.

I don't think we should unmerge it again (for the sake of progress), but I am saying that there is *much* room for improvement.
