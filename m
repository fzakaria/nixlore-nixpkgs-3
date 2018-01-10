From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] binutils: support custom ld
Date: Wed, 10 Jan 2018 02:57:22 +0000
Message-ID: <33580.c356485128@nixpkgs.nixlore.dev>
In-Reply-To: <33580@nixpkgs.nixlore.dev>
References: <33580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33580#issuecomment-356485128
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, the original motivation of this I believe was https://sourceware.org/bugzilla/show_bug.cgi?id=16177; we can just solve directly with @bgamari's rebase of the patch: https://sourceware.org/bugzilla/attachment.cgi?id=10727
