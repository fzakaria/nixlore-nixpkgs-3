From: "artemist" <artemist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] openafs: fix OpenAFS 1.6 on Linux 4.20
Date: Wed, 06 Mar 2019 15:14:34 +0000
Message-ID: <56862.c470144893@nixpkgs.nixlore.dev>
In-Reply-To: <56862@nixpkgs.nixlore.dev>
References: <56862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56862#issuecomment-470144893
X-GitHub-Login: artemist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@veprbl That's an annoying issue with struct layout randomization. i'm writing a patch I'll submit upstream after some testing, but it's out of scope for this PR (and quite possibly nixpkgs)
