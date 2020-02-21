From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grafana: made phantomjs2 optional
Date: Fri, 21 Feb 2020 15:02:40 +0000
Message-ID: <80666.r362691236@nixpkgs.nixlore.dev>
In-Reply-To: <80666@nixpkgs.nixlore.dev>
References: <80666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80666#pullrequestreview-362691236
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just talked to @WilliButz about this change. It's probably the best solution for now to make it optional just as you did (but make it disabled by default).
We shouldn't backport the change then and it would be great if you could write release notes about this in rl-2009 :)
