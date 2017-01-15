From: "rvl" <rvl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot compile haskellPackages.reflex
Date: Sun, 15 Jan 2017 08:49:20 +0000
Message-ID: <20200.c272682079@nixpkgs.nixlore.dev>
In-Reply-To: <20200@nixpkgs.nixlore.dev>
References: <20200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20200#issuecomment-272682079
X-GitHub-Login: rvl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My understanding is that nixpkgs contains only the latest ghcjs-dom ("JSaddle" implementation) but reflex-dom uses the old API. Work on updating reflex-dom seems to be progressing on a branch. Once that's complete, there may be a few other dependencies which need extra versions added to nixpkgs, but it should be too hard.
