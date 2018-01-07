From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cmake: add manpage
Date: Sun, 07 Jan 2018 11:59:06 +0000
Message-ID: <31344.c355817758@nixpkgs.nixlore.dev>
In-Reply-To: <31344@nixpkgs.nixlore.dev>
References: <31344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31344#issuecomment-355817758
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, there are a number of cases where we want to reduce build dependencies compared to interactive use. Even tho clang/cmake are not part of the stdenv on linux those still cause a verly large amount of rebuilds.
