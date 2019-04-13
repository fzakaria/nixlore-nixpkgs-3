From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/postgresql: add ensureDatabases & ensureUsers options
Date: Sat, 13 Apr 2019 19:48:27 +0000
Message-ID: <56720.c482873620@nixpkgs.nixlore.dev>
In-Reply-To: <56720@nixpkgs.nixlore.dev>
References: <56720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56720#issuecomment-482873620
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aszlig What are your thoughts on merging as is? My goal was to bring feature parity between mysql and postgresql as far as `ensureUsers` and `ensureDatabases` and this PR achieves that. There is room for improvement that you have highlighted, but since mysql already exists without a separate service that you recommended I think that a separate PR should be created to "fix" both mysql and postgreqsl after this PR has been merged.

I'm not very familiar with postgresql so I'm relying on the tests I ran plus the expertise of the reviewers listed here to confirm everything is correct... but do you have an issue with this PR being merged as is?
