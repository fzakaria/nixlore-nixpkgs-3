From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Closure size WIP
Date: Mon, 25 Jan 2016 23:50:51 +0000
Message-ID: <11597.c174734441@nixpkgs.nixlore.dev>
In-Reply-To: <11597@nixpkgs.nixlore.dev>
References: <11597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11597#issuecomment-174734441
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Probably the subversion problem was caused by GCC 5 (which closure-size had but no longer seems to have) which had some changes in that area.
