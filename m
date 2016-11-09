From: "janisozaur" <janisozaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openrct2: init at 0.0.4
Date: Wed, 09 Nov 2016 22:46:14 +0000
Message-ID: <16685.c259548797@nixpkgs.nixlore.dev>
In-Reply-To: <16685@nixpkgs.nixlore.dev>
References: <16685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16685#issuecomment-259548797
X-GitHub-Login: janisozaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We have made significant strides with openrct2, it's fully functional and architecture independent (as long as we're talking little-endian archs), this could get updated to reflect that fact.

We haven't yet made a release, but we plan on having it at some point in near future.

You may also want to know that we now have run-time option to select `rct2-data-path`: https://github.com/OpenRCT2/OpenRCT2/blob/develop/src/cmdline/RootCommands.cpp#L88
