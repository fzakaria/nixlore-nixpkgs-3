From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gmtp: fix the `Using the 'memory' GSettings backend` issue.
Date: Tue, 04 Apr 2017 00:25:53 +0000
Message-ID: <24602.c291340345@nixpkgs.nixlore.dev>
In-Reply-To: <24602@nixpkgs.nixlore.dev>
References: <24602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24602#issuecomment-291340345
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please use `wrapGAppsHook` instead - it automatically adds `dconf`, too (you don't need to specify it explicitly).
