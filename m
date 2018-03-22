From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] impureUseNativeOptimizations: add stdenv adapter
Date: Thu, 22 Mar 2018 14:54:53 +0000
Message-ID: <37600.c375335379@nixpkgs.nixlore.dev>
In-Reply-To: <37600@nixpkgs.nixlore.dev>
References: <37600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37600#issuecomment-375335379
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dtzWill No, I don't -- all the hotpath is in the emulator. I'm not sure how much of that optimization comes from specific instructions and how much from `-mtune` (usage of specific opcodes vs others etc.) -- it's an interesting question (but I don't have motivation to check this now, maybe later).
