From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] purescript: pin dependencies witih callHackage. Closes #23036.
Date: Thu, 02 Mar 2017 12:17:16 +0000
Message-ID: <23301.c283638419@nixpkgs.nixlore.dev>
In-Reply-To: <23301@nixpkgs.nixlore.dev>
References: <23301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23301#issuecomment-283638419
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would assume that Hydra just won't compile that package in its current form. IFD won't be evaluated due to Hydra running Nix in "restricted mode".
