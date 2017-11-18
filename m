From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kodi: 17.4 -> 17.6 and move to cmake
Date: Sat, 18 Nov 2017 10:28:32 +0000
Message-ID: <29830.c345433154@nixpkgs.nixlore.dev>
In-Reply-To: <29830@nixpkgs.nixlore.dev>
References: <29830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29830#issuecomment-345433154
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It has a number of security patches (specifically with regards to ffmpeg) - we should probably backport this to 17.09. I'll do later during the weekend.
