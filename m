From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Hard-coded /usr/share in canon-cups-ufr2-2.90
Date: Fri, 20 Jan 2017 16:14:27 +0000
Message-ID: <21955.c274111675@nixpkgs.nixlore.dev>
In-Reply-To: <21955@nixpkgs.nixlore.dev>
References: <21955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21955#issuecomment-274111675
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Try also to:
1) Use `libredirect` for all binaries instead of custom `preload.c`;
2) Cherry-pick [this patch](https://github.com/abbradar/nixpkgs/commit/fe714be255b317ca773ffb3edb949a9af243ee7f).
