From: "michaelpj" <michaelpj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] heatseeker: 1.5.1 -> 1.7.1
Date: Mon, 09 Mar 2020 15:51:56 +0000
Message-ID: <82017.c596613601@nixpkgs.nixlore.dev>
In-Reply-To: <82017@nixpkgs.nixlore.dev>
References: <82017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82017#issuecomment-596613601
X-GitHub-Login: michaelpj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah yes, you still need the patch. It fails at runtime without it. I guess the tests don't exercise that case!

I haven't actually sent a patch upstream since I don't know how to patch it properly, the fix I did in the other PR is Nix-specific.
