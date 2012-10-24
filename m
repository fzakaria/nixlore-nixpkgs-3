From: "falsifian" <falsifian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Update libdrm and mesa to fix https://github.com/NixOS/nixpkgs/issues/163
Date: Wed, 24 Oct 2012 16:01:39 +0000
Message-ID: <171.c9745136@nixpkgs.nixlore.dev>
In-Reply-To: <171@nixpkgs.nixlore.dev>
References: <171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171#issuecomment-9745136
X-GitHub-Login: falsifian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

An alternative to updating mesa and libdrm is to roll xf86-video-ati back to 6.14.4.  I have tested that against 2fed9df (just changing back the three lines in that commit for the version, URL and sha); tonight (PT) I will test that change against master.  My conversation with #radeon gave me the impression that 6.14.6 shouldn't be working anyone else anyway; can anyone using the radeon driver prove me wrong?  (Maybe I should ask nix-dev...)
