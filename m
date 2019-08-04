From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yder: 1.4.6 -> 1.4.7
Date: Sun, 04 Aug 2019 19:30:53 +0000
Message-ID: <65966.c518029830@nixpkgs.nixlore.dev>
In-Reply-To: <65966@nixpkgs.nixlore.dev>
References: <65966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65966#issuecomment-518029830
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh no :(
Can anyone with MacOS please help me debug this?
I think the error means that the test execution cannot find the library at runtime - so I think patching that `WORKING_DIRECTORY ${TST_DIR}` line away should probably fix it.
