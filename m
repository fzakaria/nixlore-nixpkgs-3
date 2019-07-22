From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ripgrep: turn withPCRE2 on by default
Date: Mon, 22 Jul 2019 09:58:58 +0000
Message-ID: <65254.c513726223@nixpkgs.nixlore.dev>
In-Reply-To: <65254@nixpkgs.nixlore.dev>
References: <65254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65254#issuecomment-513726223
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was wondering about the closure size implications of this PR. The `ripgrep` binary is inflated by 0.9M (previous 5.0M, now 5.9M) with no extra runtime dependencies. :+1:
