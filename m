From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mendeley: 1.17.9 -> 1.17.10
Date: Wed, 14 Jun 2017 17:35:27 +0000
Message-ID: <26574.c308504056@nixpkgs.nixlore.dev>
In-Reply-To: <26574@nixpkgs.nixlore.dev>
References: <26574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26574#issuecomment-308504056
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, right, the dependency on qt isn't/wasn't in the binary cache yet and since that takes forever I thought I'd ... well anyway that was silly.  Anyway, looks like the CI bot is happy with it at least :), and I've tested it on a local branch based on 17.03; will report once confirm on master.
