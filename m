From: "disassembler" <disassembler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xpointerbarrier: init at 17.10
Date: Mon, 23 Oct 2017 13:48:33 +0000
Message-ID: <30721.r71186280@nixpkgs.nixlore.dev>
In-Reply-To: <30721@nixpkgs.nixlore.dev>
References: <30721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30721#pullrequestreview-71186280
X-GitHub-Login: disassembler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

`nox-review` passes. Tested running `result/bin/xpointerbarrier 0 0 1000 1000 -v` and it successfully traps the cursor in the area.

Reviewed-by: disassembler <disassembler@users.noreply.github.com>
