From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Status of Zen-kernel
Date: Mon, 27 Jul 2020 19:41:48 +0000
Message-ID: <74834.c664599068@nixpkgs.nixlore.dev>
In-Reply-To: <74834@nixpkgs.nixlore.dev>
References: <74834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/74834#issuecomment-664599068
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

At the very least, it carries the futex-wait-multiple patchset which is not found in any pre-built NixOS kernel to my knowledge.

I went ahead and packaged it for Nixpkgs in https://github.com/NixOS/nixpkgs/pull/94027, feel free to test.
