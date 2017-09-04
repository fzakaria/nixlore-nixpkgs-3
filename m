From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Support High Sierra on Darwin
Date: Mon, 04 Sep 2017 15:15:47 +0000
Message-ID: <27318.c326985737@nixpkgs.nixlore.dev>
In-Reply-To: <27318@nixpkgs.nixlore.dev>
References: <27318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27318#issuecomment-326985737
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like @NeQuissimus upgraded coreutils (in 17.09 and staging) which broke the patch we apply for High Sierra compatibility (by making it unnecessary, presumably). I'm out and about right now but if someone just wants to just kill that darwin patch on staging and 17.09, I'd expect that to fix it.
