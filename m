From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages_grsec.kernelHeaders: fix build
Date: Fri, 08 Apr 2016 13:08:20 +0000
Message-ID: <14530.c207424931@nixpkgs.nixlore.dev>
In-Reply-To: <14530@nixpkgs.nixlore.dev>
References: <14530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14530#issuecomment-207424931
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I honestly do not know to what extent it is really necessary to extract the headers from a kernel source tree with the grsecurity patch applied. I would hope that grsecurity does not in fact change the public kernel interfaces. It may very well be that all that is required are vanilla kernel headers that are compatible with the grsecurity kernel sources.

Agreed.
