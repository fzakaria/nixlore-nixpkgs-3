From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium: fix aarch64 build
Date: Tue, 26 Nov 2019 00:28:47 +0000
Message-ID: <74015.c558403707@nixpkgs.nixlore.dev>
In-Reply-To: <74015@nixpkgs.nixlore.dev>
References: <74015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74015#issuecomment-558403707
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, I just realized, the PR was against staging. That wouldn't have been necessary, I think, since chromium doesn't have any downstream. Or is this an aarch64-specific thing?

Let's pick this into stable, on next staging merge.
