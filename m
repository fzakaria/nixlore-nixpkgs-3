From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Revert "haskellPackages.{SC,sc}alendar: nullify to fix ofborg eval"
Date: Tue, 26 Dec 2017 21:27:22 +0000
Message-ID: <33089.c354014962@nixpkgs.nixlore.dev>
In-Reply-To: <33089@nixpkgs.nixlore.dev>
References: <33089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33089#issuecomment-354014962
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Even broken packages shouldn't be breaking **evaluation**, I believe.
