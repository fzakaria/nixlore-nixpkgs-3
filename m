From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.panel: 1.10.0 -> 1.11.2, python3Packages.panel-material-ui: 0.16.7 -> 0.17.0
Date: Sat, 19 Dec 2026 20:28:05 +0000
Message-ID: <599003.c7874175064@nixpkgs.nixlore.dev>
In-Reply-To: <599003@nixpkgs.nixlore.dev>
References: <599003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599003#issuecomment-7874175064
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > I don’t really understand why a test fails for `python314Packages.imageio` on aarch64-darwin :
> 
> I’d prefer not to modify the `imagio` package in this PR. It seem that it now magically builds and there have been no build failure reported for this imageio test elsewhere.

Working/Failing part-time is the definitions of "flaky".

It's fine not to change it here. You asked why it was failing and I told you along with the fix (so you would know what to do with similar problems in the future).
