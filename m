From: "michaelpj" <michaelpj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arbtt service: init
Date: Sun, 01 Jan 2017 19:00:13 +0000
Message-ID: <21570.c269914826@nixpkgs.nixlore.dev>
In-Reply-To: <21570@nixpkgs.nixlore.dev>
References: <21570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21570#issuecomment-269914826
X-GitHub-Login: michaelpj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, it's already a user service, but it's just that enabling it seems to enable it for all users. I guess there isn't really a sensible way this could work without some kind of user-specific nixos configuration, which doesn't seem to exist yet.
