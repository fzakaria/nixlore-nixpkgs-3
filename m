From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] udisks2: 2.1.6 -> 2.1.8, extend workaround to include musl
Date: Mon, 26 Mar 2018 17:26:34 +0000
Message-ID: <37810.c376245782@nixpkgs.nixlore.dev>
In-Reply-To: <37810@nixpkgs.nixlore.dev>
References: <37810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37810#issuecomment-376245782
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, right, it needed additional deps (blockdev, etc.) that seemed beyond scope for what I was working on (particularly ensuring NixOS worked across such changes)... part of the `storaged-project`.  Which I see you tackled in that PR! \o/

I'll separate this out then, thanks for putting together that PR and pointing me to it!
