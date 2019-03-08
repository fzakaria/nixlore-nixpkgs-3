From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Typed `nixpkgs.config` with Gentoo-like use-flags
Date: Fri, 08 Mar 2019 13:13:37 +0000
Message-ID: <56227.c470923915@nixpkgs.nixlore.dev>
In-Reply-To: <56227@nixpkgs.nixlore.dev>
References: <56227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56227#issuecomment-470923915
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yay, I got a pretty okay marriage with NixOS's `nixpkgs.config`, but the patches need substantial cleanup, also `config.platform` issue needs some more work. But now I know what I'm not going to change anymore so I pushed here the part that I think should be safe to cherry-pick onto master (up to `functionTo` controversy), the rest I stashed away till tomorrow.

Please do not merge this with a merge button, I want to continue in this issue.
