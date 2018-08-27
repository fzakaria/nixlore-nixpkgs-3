From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] [staging]: texlive: 2017 -> 2018
Date: Mon, 27 Aug 2018 16:07:35 +0000
Message-ID: <45432.c416278116@nixpkgs.nixlore.dev>
In-Reply-To: <45432@nixpkgs.nixlore.dev>
References: <45432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45432#issuecomment-416278116
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm when I tried this I was getting problems with missing fixedHashes.nix, will investigate then...

Oh, user error it appears? Was using revision b04015b1679e2082c9521d8cb451362b45ff6c37, using 66ea6c4221ffda6d7acc265090f5337af3a1802d does the trick.  Not sure how I got the wrong revision, but it was all clear from the command-line! O:).

EDIT: For whatever reason github lists the commits in the wrong order? Oh well, sorry for the noise.
