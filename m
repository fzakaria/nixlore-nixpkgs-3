From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add release-notes for unstable revision
Date: Fri, 06 Feb 2015 13:31:02 +0000
Message-ID: <6187.c73236243@nixpkgs.nixlore.dev>
In-Reply-To: <6187@nixpkgs.nixlore.dev>
References: <6187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6187#issuecomment-73236243
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wmertens @iElectric not quite like this, the old `steamChroot` with its old semantics is indeed gone (`steamOriginal` is an original package from Valve, another bad name from me), however, all the old infrastructure is in place. This benefits end users a lot (just install and run `steam` as user instead of all `-chrootenv` root-needing scripts), but if one wants to have an old behavior, the actual change is tiny: https://github.com/NixOS/nixpkgs/commit/238fe730b94ee163adfd5133870f30e34e1fc5e6
