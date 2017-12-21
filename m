From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] kde-applications: 17.08.3 -> 17.12.0
Date: Thu, 21 Dec 2017 14:45:28 +0000
Message-ID: <32927.c353368303@nixpkgs.nixlore.dev>
In-Reply-To: <32927@nixpkgs.nixlore.dev>
References: <32927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32927#issuecomment-353368303
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Perhaps you should remove all traces of kdelibs and fix packages using it (whatever is appropriate: build without kdelibs, mark as broken or even drop)

Any package that still refers to kdelibs should be dropped. We warned everyone 8 months ago that this was going to happen.
