From: "tokudan" <tokudan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mbuffer: 20160613 -> 20170806
Date: Sun, 27 Aug 2017 15:59:10 +0000
Message-ID: <28612.c325207157@nixpkgs.nixlore.dev>
In-Reply-To: <28612@nixpkgs.nixlore.dev>
References: <28612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28612#issuecomment-325207157
X-GitHub-Login: tokudan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The changelog lists an error with a thread-unsafe sleep being used in the old version and some other minor fixes.
I do not know the exact impact as I usually do not use the function that would use that, but assume it could lead to some hard to diagnose errors, so I thought I'd just throw it into 17.03 since it's a very quick rebuild.
