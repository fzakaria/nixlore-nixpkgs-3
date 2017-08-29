From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python.pkgs.numpy: fix patch
Date: Tue, 29 Aug 2017 14:11:01 +0000
Message-ID: <28669.c325676396@nixpkgs.nixlore.dev>
In-Reply-To: <28669@nixpkgs.nixlore.dev>
References: <28669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28669#issuecomment-325676396
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The patch wasn't applying. There were some changes in the numpy code. This should only affect non-gcc systems (darwin).
