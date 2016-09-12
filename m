From: "obadz" <obadz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virtualbox: 5.0.20 -> 5.1.2 (and guest additions)
Date: Mon, 12 Sep 2016 11:45:31 +0000
Message-ID: <17502.c246323152@nixpkgs.nixlore.dev>
In-Reply-To: <17502@nixpkgs.nixlore.dev>
References: <17502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17502#issuecomment-246323152
X-GitHub-Login: obadz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `cpu_has_pge`-related error on 32bit builds is likely due to this kernel commit:
https://github.com/torvalds/linux/commit/c109bf95992b391bb40bc37c5d309d13fead99b5#diff-50675dc9feb4907f4c937016f51f0928
