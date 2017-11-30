From: "florianjacob" <florianjacob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [WIP] staytus, staytus-module: init at 2017-11-08
Date: Thu, 30 Nov 2017 12:35:35 +0000
Message-ID: <31475.c348176060@nixpkgs.nixlore.dev>
In-Reply-To: <31475@nixpkgs.nixlore.dev>
References: <31475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31475#issuecomment-348176060
X-GitHub-Login: florianjacob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ravloony regarding declarative mysql users & databases part: I'd consider to use `databaseHost = "localhost";` instead of `127.0.0.1` / double-check if `127.0.0.1` really works. piwik uses `127.0.0.1` as default host as well, but socket authentication did not work properly with that, so I patched the default to be `localhost`. Apart from that I've nothing to add in terms of declarative mysql, looks good!
