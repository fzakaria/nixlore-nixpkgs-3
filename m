From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "rustc: 1.31.0 -> 1.32.0"
Date: Fri, 08 Feb 2019 10:10:39 +0000
Message-ID: <55379.c461753650@nixpkgs.nixlore.dev>
In-Reply-To: <55379@nixpkgs.nixlore.dev>
References: <55379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55379#issuecomment-461753650
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apparently the rustfmt update to 1.0.1 depended on the rustc update. I'll revert that too and cherry-pick it to staging instead.
