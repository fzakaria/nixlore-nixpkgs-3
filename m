From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Document likely breakage when people update the kernel.
Date: Sat, 01 Nov 2014 16:41:44 +0000
Message-ID: <4759.c61374188@nixpkgs.nixlore.dev>
In-Reply-To: <4759@nixpkgs.nixlore.dev>
References: <4759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4759#issuecomment-61374188
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, updating grsecurity also requires the patch to be already released. So it would be better to pin the grsecurity base kernel version to update this separately.
