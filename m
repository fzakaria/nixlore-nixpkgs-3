From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/networkd: add missing options
Date: Tue, 31 Jul 2018 06:13:50 +0000
Message-ID: <44233.r141811769@nixpkgs.nixlore.dev>
In-Reply-To: <44233@nixpkgs.nixlore.dev>
References: <44233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44233#pullrequestreview-141811769
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This doesn't look to bad. I have not checked every option there is.

One thing that always was an issue in the past:
How do we keep that list updated? What was your process to add(&test) the missing fields?

Are you targeting the current systemd-networkd version from unstable or from the systemd master branch?
