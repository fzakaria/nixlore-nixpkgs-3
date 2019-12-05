From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] php74: init at 7.4.0
Date: Thu, 05 Dec 2019 06:35:13 +0000
Message-ID: <73151.c561992555@nixpkgs.nixlore.dev>
In-Reply-To: <73151@nixpkgs.nixlore.dev>
References: <73151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73151#issuecomment-561992555
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Izorkin The reason my PR was picked over this one is because mine was easier to test because it didn't affect older versions. It only pushed the new version in without causing rebuilds of the older versions.

But if you want to do the refactorings to add new options and things I think that would belong in a new PR rather than rebasing this due to the obvious conflicts that has appeared.

Also: inclusion of a flag for disabling ipv6 is something I don't see the point in doing, if you don't want ipv6 in your life you can disable it on an operating system level.
