From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [r19.03] dosbox: add patches for CVE-2019-7165 & CVE-2019-12594
Date: Mon, 15 Jul 2019 18:17:54 +0000
Message-ID: <64729.c511513105@nixpkgs.nixlore.dev>
In-Reply-To: <64729@nixpkgs.nixlore.dev>
References: <64729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64729#issuecomment-511513105
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just the normal don't-introduce-behaviour-changes-on-stable. Even though it might just _look_ minor in terms of version number, I think it's one of those things where dosbox development has just slowed to the point that this level of version change is as significant as it gets. cf. Linux before they did the 3.0 jump.
