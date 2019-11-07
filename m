From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix package metadata like version and homepage
Date: Thu, 07 Nov 2019 16:21:27 +0000
Message-ID: <72922.c551153071@nixpkgs.nixlore.dev>
In-Reply-To: <72922@nixpkgs.nixlore.dev>
References: <72922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72922#issuecomment-551153071
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>Thanks, I didn't know the "R" wasn't part of the version.

@rnhmjoj  It is not used by most other distros, but it seems actually the official version.

https://repology.org/project/vapoursynth/versions
https://github.com/vapoursynth/vapoursynth/releases
http://www.vapoursynth.com/

It might be better fixed on repology to just ignore the R to better compare the versions. I reverted the change!
