From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python: pytest: 5.2.4 -> 5.3.1
Date: Wed, 04 Dec 2019 00:49:11 +0000
Message-ID: <74917.c561424267@nixpkgs.nixlore.dev>
In-Reply-To: <74917@nixpkgs.nixlore.dev>
References: <74917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74917#issuecomment-561424267
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

a lot of the python packages have tests, it's just that this will kick off around 5k-8k rebuilds per platform, some of which may break
