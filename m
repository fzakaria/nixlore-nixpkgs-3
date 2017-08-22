From: "bachp" <bachp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] module gitlab-runner: introduce configOptions and configFile
Date: Tue, 22 Aug 2017 17:02:12 +0000
Message-ID: <28293.c324089568@nixpkgs.nixlore.dev>
In-Reply-To: <28293@nixpkgs.nixlore.dev>
References: <28293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28293#issuecomment-324089568
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would like to keep `configText` and only fall back to the new config if it is not set, this would also avoid the compatibility break.
