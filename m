From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgsMusl, pkgsi686Linux, pkgsStatic: fix infinite recursion with overlays
Date: Tue, 26 Mar 2019 22:27:32 +0000
Message-ID: <58246.c476877370@nixpkgs.nixlore.dev>
In-Reply-To: <58246@nixpkgs.nixlore.dev>
References: <58246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58246#issuecomment-476877370
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see, good to know, thanks.

Then backporting a piece of 83ae1ffed43f5dc54bcfd58655974293d215df6e this depends on (i.e. without the big comment about `config` hunk) LGTM.
