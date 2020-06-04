From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: automatically download virtualbox oracle extpack if allowUnfree = true
Date: Thu, 04 Jun 2020 01:19:45 +0000
Message-ID: <34796.c638543853@nixpkgs.nixlore.dev>
In-Reply-To: <34796@nixpkgs.nixlore.dev>
References: <34796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34796#issuecomment-638543853
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR was originally about updating the virtualbox derivation so the extpack could be downloaded automatically.

This was implemented in #44896.

flokli was also [talking](https://github.com/NixOS/nixpkgs/issues/34796#issuecomment-406372825) about modifying the virtualbox derivation so that it doesn't have to be rebuilt when you enable the extpack.  This hasn't been implemented yet.
