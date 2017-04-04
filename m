From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gmtp: fix the `Using the 'memory' GSettings backend` issue.
Date: Tue, 04 Apr 2017 07:47:55 +0000
Message-ID: <24602.c291421544@nixpkgs.nixlore.dev>
In-Reply-To: <24602@nixpkgs.nixlore.dev>
References: <24602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24602#issuecomment-291421544
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was going to sleep and didn't notice that it _already_ uses `wrapGAppsHook`, sorry. We have recently made it so `wrapGAppsHook` automatically adds `dconf` as necessary; have you seen if the latest channel works for you?
