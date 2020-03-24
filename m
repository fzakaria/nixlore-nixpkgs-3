From: "robertodr" <robertodr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkl: 2019.5.281 -> 2020.0.166 (Linux only)
Date: Tue, 24 Mar 2020 16:08:25 +0000
Message-ID: <83277.c603334541@nixpkgs.nixlore.dev>
In-Reply-To: <83277@nixpkgs.nixlore.dev>
References: <83277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83277#issuecomment-603334541
X-GitHub-Login: robertodr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> maybe because of ?
> 
> > # Darwin is pinned to 2019.3 because the DMG does not unpack; see here for details:

Indeed. The issue linked to in the derivation is still open. I can try to update for Darwin too, but I don't have a way to test it locally.
