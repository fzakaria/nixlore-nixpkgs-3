From: "ts468" <ts468@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocaml modules needed for XAPI (XenServer)
Date: Wed, 15 Jul 2015 18:13:22 +0000
Message-ID: <8672.c121699712@nixpkgs.nixlore.dev>
In-Reply-To: <8672@nixpkgs.nixlore.dev>
References: <8672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8672#issuecomment-121699712
X-GitHub-Login: ts468
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So would it be possible to change to fetchFromGithub lazily in further updates as well, just as there are so many packages involved to get XAPI in? Maybe at the same time the packages could be changed from stdenv.mkDerivation to buildOcaml as well.

About #8705, just for clarification, are you objecting the renaming in general, or just the way I went about doing it? In the first case, are there any naming guidelines that I could follow? In the second case, do you know of a way of introducing deprecation warnings for the old names and leave them as links to the new names?
