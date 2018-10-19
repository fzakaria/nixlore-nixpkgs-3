From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't create new project with Stack
Date: Fri, 19 Oct 2018 12:59:57 +0000
Message-ID: <45652.c431354936@nixpkgs.nixlore.dev>
In-Reply-To: <45652@nixpkgs.nixlore.dev>
References: <45652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45652#issuecomment-431354936
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ElvishJerricco, no automatic updates take place on `release-18.03`. You'll have to run `hackage2nix` manually yourself, if you want to generate an update for `hackage-packages.nix`.
