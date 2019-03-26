From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgsMusl, pkgsi686Linux, pkgsStatic: fix infinite recursion with overlays
Date: Tue, 26 Mar 2019 16:13:32 +0000
Message-ID: <58246.c476725399@nixpkgs.nixlore.dev>
In-Reply-To: <58246@nixpkgs.nixlore.dev>
References: <58246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58246#issuecomment-476725399
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

But does this happen on 19.03? Did it happen before 83ae1ffed43f5dc54bcfd58655974293d215df6e? Maybe that commit was not really a noop and `inherit overlays` is enough there?

(I was planning to investigate in the next bit of free time, but that's not going to be today, it seems, so sorry for not being constructive.)
