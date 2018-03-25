From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] geogebra: add archive.org link for 5-0-444-0
Date: Sun, 25 Mar 2018 10:33:36 +0000
Message-ID: <37757.c375960319@nixpkgs.nixlore.dev>
In-Reply-To: <37757@nixpkgs.nixlore.dev>
References: <37757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37757#issuecomment-375960319
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

true, this has been introduced by https://github.com/NixOS/nixpkgs/commit/8df7571bbcaebae2cc04fe7575f851af766c19c2#diff-bb69272631310093655bbfd118634d07

In the end I'm not sure if we want to create some extra load to our infrastructure for such a small package which just consists of some JARs being unpacked (as stated in the commit message).

As I'm no core member of this project so I'd like to know how you'd proceed here. Use our binary caching and should we keep the `archive.org` link just in case?
