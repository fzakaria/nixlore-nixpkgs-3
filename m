From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qmapshack: 1.12.3 -> 1.13.0
Date: Thu, 27 Jun 2019 21:36:11 +0000
Message-ID: <63830.c506520824@nixpkgs.nixlore.dev>
In-Reply-To: <63830@nixpkgs.nixlore.dev>
References: <63830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63830#issuecomment-506520824
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please use `fetchpatch` or `fetchurl` to insert the two patches. From the header it appears that they are directly pulled from a URL. There is no need to host them in nixpkgs when they are available for direct download.
