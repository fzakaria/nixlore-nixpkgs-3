From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Linking errors on `staging-next`, missing flags
Date: Fri, 28 Dec 2018 11:21:04 +0000
Message-ID: <53001.c450344069@nixpkgs.nixlore.dev>
In-Reply-To: <53001@nixpkgs.nixlore.dev>
References: <53001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53001#issuecomment-450344069
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Gentoo is patching them to add the missing libraries:

https://data.gpo.zugaina.org/gentoo/media-sound/timemachine/timemachine-0.3.3-r1.ebuild
https://data.gpo.zugaina.org/gentoo/media-sound/timemachine/files/timemachine-0.3.3-underlinking.patch

https://data.gpo.zugaina.org/gentoo/media-sound/lash/lash-0.5.4-r3.ebuild
https://data.gpo.zugaina.org/gentoo/media-sound/lash/files/lash-0.5.4-underlinking.patch
