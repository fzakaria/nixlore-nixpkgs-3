From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/gitea: make use of declarative features where applicable
Date: Fri, 10 Apr 2020 11:02:32 +0000
Message-ID: <61923.c611984872@nixpkgs.nixlore.dev>
In-Reply-To: <61923@nixpkgs.nixlore.dev>
References: <61923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61923#issuecomment-611984872
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@pvgoran it has been done, and it doesn't make any sense to change it back now either.

The few users that used gitea and had nonstandard usernames would already have migrated when switching to 19.09. We can add a release note entry if there's still people late at the party migrating now to 19.09, but I see zero benefit adding error-prone migration code half a year after most people already migrated.
