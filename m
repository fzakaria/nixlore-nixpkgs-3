From: "NickHu" <NickHu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mfc9332cdw: init at 1.1.3-0/1.1.4-0
Date: Wed, 27 May 2020 12:34:03 +0000
Message-ID: <88914.r419145532@nixpkgs.nixlore.dev>
In-Reply-To: <88914@nixpkgs.nixlore.dev>
References: <88914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88914#pullrequestreview-419145532
X-GitHub-Login: NickHu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I guess the final thing to do is change the commit and PR title to something like

`mfc9332cdw: init at 1.1.3-0`

There is also no corresponding entry in `pkgs/top-level/all-packages.nix`, so how exactly are you building and using this? There are a bunch of Brother drivers scattered in `pkgs/misc/cups/drivers`, but you're right that they should probably sit in their own subdirectory. There is certainly a lot of cruft in this section of nixpkgs and it could do with a cleanup...
