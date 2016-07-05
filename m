From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnupg: make optional dependencies optional
Date: Tue, 05 Jul 2016 11:06:05 +0000
Message-ID: <16723.c230449891@nixpkgs.nixlore.dev>
In-Reply-To: <16723@nixpkgs.nixlore.dev>
References: <16723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16723#issuecomment-230449891
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

All these extra function arguments seem redundant to me. If I want to disable use of `adns`, then I'll use `gnupg.override { adns = null; }` rather than `gnupg.override { adnsSuppport = false; }`.
