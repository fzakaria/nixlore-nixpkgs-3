From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prometheus: disable tests
Date: Fri, 10 Aug 2018 22:10:12 +0000
Message-ID: <44864.c412219594@nixpkgs.nixlore.dev>
In-Reply-To: <44864@nixpkgs.nixlore.dev>
References: <44864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44864#issuecomment-412219594
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's not helpful. Tests in Nixpkgs are disabled due to failure, breakage, etc. all the time, [search for `"doCheck = false;"`](https://github.com/NixOS/nixpkgs/search?p=1&q=%22doCheck+%3D+false%3B%22&unscoped_q=%22doCheck+%3D+false%3B%22). At the moment, package is broken and people running Prometheus 2 can't rebuild systems anymore.
