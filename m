From: "michaelpj" <michaelpj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] redshift: allow using geoclue2 as the location provider
Date: Sat, 21 Oct 2017 17:42:07 +0000
Message-ID: <30634.c338419788@nixpkgs.nixlore.dev>
In-Reply-To: <30634@nixpkgs.nixlore.dev>
References: <30634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30634#issuecomment-338419788
X-GitHub-Login: michaelpj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What do you think about changing the default provider? I guess it's a bit annoying to break people's configuration, but I think `geoclue2` is better as it doesn't require any configuration other than enabling the service.
