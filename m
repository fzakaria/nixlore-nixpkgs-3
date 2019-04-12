From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buck: 2017.10.01.01 -> 2019.01.10.01
Date: Fri, 12 Apr 2019 15:04:44 +0000
Message-ID: <59340.c482608757@nixpkgs.nixlore.dev>
In-Reply-To: <59340@nixpkgs.nixlore.dev>
References: <59340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59340#issuecomment-482608757
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not familiar with buck but the documentation mentions a daemon program `buckd`

the daemon `buckd` is started the [first time `buck` is executed](https://buckbuild.com/concept/buckd.html)
> [...] Has buckd been removed?

yes, it was removed https://github.com/facebook/buck/commit/dd7ecf22814b33b61b485f454b846f55cf563d98, also if you download their [binary releases](https://github.com/facebook/buck/releases/tag/v2019.01.10.01), it does not ship `buckd` anymore.
