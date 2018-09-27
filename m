From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] patchelf: 0.10-pre-20180108 -> 0.10-pre-20180509, minor touchup
Date: Thu, 27 Sep 2018 22:53:09 +0000
Message-ID: <45449.c425267536@nixpkgs.nixlore.dev>
In-Reply-To: <45449@nixpkgs.nixlore.dev>
References: <45449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45449#issuecomment-425267536
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `virtualbox` uses `patchelfUnstable`. When I build it locally with this update, the build succeeds but there's a weird error message:

It **looks** like it uses patchelfUnstable but it doesn't, haha.  Things look better after #47444 either with or without updating patchelfUnstable.  LMK if you try it and if that's your findings as well.
