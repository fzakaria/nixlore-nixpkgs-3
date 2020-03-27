From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [discussion] shared yarnPackages.nix to reduce evaluation overhead
Date: Fri, 27 Mar 2020 14:43:57 +0000
Message-ID: <83499.c605038726@nixpkgs.nixlore.dev>
In-Reply-To: <83499@nixpkgs.nixlore.dev>
References: <83499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/83499#issuecomment-605038726
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a nice idea. It would further reduce the number of entries from 7985 (nodePackages + yarnPackages) to 6567 (~-18%)
