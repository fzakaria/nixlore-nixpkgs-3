From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libev: Resolve build problem on OSX 10.9.5
Date: Fri, 08 May 2015 02:04:49 +0000
Message-ID: <7732.c100074837@nixpkgs.nixlore.dev>
In-Reply-To: <7732@nixpkgs.nixlore.dev>
References: <7732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7732#issuecomment-100074837
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You should clarify what you're working around. Leaving it conditional is probably a good idea, to avoid unnecessary rebuilds (what I meant to say is that focusing on the details of the problem is detrimental if it prevents a simple fix, which is what seems to have happened in this case).
