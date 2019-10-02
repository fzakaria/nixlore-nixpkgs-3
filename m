From: "athas" <athas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libclc: 2017-11-29 -> 2019-06-09
Date: Wed, 02 Oct 2019 16:39:54 +0000
Message-ID: <62890.c537578162@nixpkgs.nixlore.dev>
In-Reply-To: <62890@nixpkgs.nixlore.dev>
References: <62890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62890#issuecomment-537578162
X-GitHub-Login: athas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If the aarch64 failure is a blocker for 19.09 (note the current libclc does not work *at all* on any platform), I recommend just disabling aarch64 (no idea how).  I have no way to debug it, since I do not have access to an aarch64 machine.
