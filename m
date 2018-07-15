From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hydron: init at 2018-07-11
Date: Sun, 15 Jul 2018 22:42:38 +0000
Message-ID: <43308.r137280395@nixpkgs.nixlore.dev>
In-Reply-To: <43308@nixpkgs.nixlore.dev>
References: <43308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43308#pullrequestreview-137280395
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

These options seem a bit arbitrary, do a lot of users of hydron regularly add/remove certain tags and remove ids?

It might be better to just provide a single option that allows the user to easily execute other commands before start. Although that can be done by using `systemd.services.hydron.script = mkBefore "some command";` already iirc.
