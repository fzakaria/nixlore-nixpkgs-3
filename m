From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] [WIP] Update Azure sdk
Date: Tue, 16 Jul 2019 19:49:28 +0000
Message-ID: <63612.c511959946@nixpkgs.nixlore.dev>
In-Reply-To: <63612@nixpkgs.nixlore.dev>
References: <63612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63612#issuecomment-511959946
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jonringer I applied all the changes in #60435 and rebased it off of master. Can you please give that PR a try, I'd like to get it merged soon/today if possible.

I like the idea of having a common overlay we can apply to all packages, can this PR be built on top of #60435 once it lands on master to DRY up the code?
