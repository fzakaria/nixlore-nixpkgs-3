From: "athas" <athas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ispc: add x86_64-darwin to platforms.
Date: Mon, 14 Oct 2019 20:00:50 +0000
Message-ID: <70846.c541889374@nixpkgs.nixlore.dev>
In-Reply-To: <70846@nixpkgs.nixlore.dev>
References: <70846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70846#issuecomment-541889374
X-GitHub-Login: athas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sure, but what happens next time this flaky test suite fails?  It's already been reduced to pointlessness, since to work reliably on Hydra, it only uses SSE2 instructions, and *nobody* interested in using ISPC is going to stick to SSE2.
