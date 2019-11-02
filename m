From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: Switch to system users
Date: Sat, 02 Nov 2019 21:25:50 +0000
Message-ID: <71055.c549082603@nixpkgs.nixlore.dev>
In-Reply-To: <71055@nixpkgs.nixlore.dev>
References: <71055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71055#issuecomment-549082603
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So the new policy would be: Every service should use either `isSystemUser` or `DynamicUser`?
Is this documented in the manual? I couldn't see it at a glance (quick grep).
