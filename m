From: "LashaKamadadze" <LashaKamadadze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sable-desktop: init at 26.12.3
Date: Wed, 21 Oct 2026 02:47:28 +0000
Message-ID: <573087.c6306751402@nixpkgs.nixlore.dev>
In-Reply-To: <573087@nixpkgs.nixlore.dev>
References: <573087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573087#issuecomment-6306751402
X-GitHub-Login: LashaKamadadze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261021024728.dqrxuMHFUoJsYMgVgiUwI-2seso21EpcKCMASO-y_Yk@z>

Thanks, good points. I'll first update \`sable-unwrapped\` to 2.0.3 in a separate PR, then rebase this one on top of it and reuse its frontend. Meanwhile this one waits for the CEF bump.
