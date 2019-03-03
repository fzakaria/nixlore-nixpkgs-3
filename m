From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/34] replace deprecated usage of PermissionsStartOnly (part 2)
Date: Sun, 03 Mar 2019 17:19:18 +0000
Message-ID: <56265.c469043710@nixpkgs.nixlore.dev>
In-Reply-To: <56265@nixpkgs.nixlore.dev>
References: <56265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56265#issuecomment-469043710
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Regarding `rmilter`, I intend to remove it as soon as 19.03 released. It deprecated, and almost abandoned by upstream (most of features already built-in into `rspamd`). So if this patch plan to hit 19.03, better to keep all as-is (If I remmeber right, startup process heavy relied on proper permission setup in `/var`), otherwise -- I don't care due planned removal.

Thanks for the reply @avnik! The plan for these commits is 19.09 so I've gone ahead and removed the commit for rmilter.
