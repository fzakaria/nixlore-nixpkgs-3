From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arion: init at 0.1.0.0
Date: Mon, 14 Oct 2019 13:01:42 +0000
Message-ID: <71092.c541663840@nixpkgs.nixlore.dev>
In-Reply-To: <71092@nixpkgs.nixlore.dev>
References: <71092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71092#issuecomment-541663840
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@roberth Thanks for the additional explanation.

I think one of the things I'm having a hard time following is why this is split into a `default.nix` file and an `arion.nix` file?  Would it be possible to just put everything in one file?

If not, could you add some documentation explaining the reason for the split?  I think I'm having a tough time following what is going on in this derivation.
