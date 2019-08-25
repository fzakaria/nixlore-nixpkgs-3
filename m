From: "c0deaddict" <c0deaddict@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/transmission: make user configurable
Date: Sun, 25 Aug 2019 12:23:51 +0000
Message-ID: <67393.c524625969@nixpkgs.nixlore.dev>
In-Reply-To: <67393@nixpkgs.nixlore.dev>
References: <67393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67393#issuecomment-524625969
X-GitHub-Login: c0deaddict
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A system user account (named `downloads`), and in a group of which my user is also a member so that I can also access the files (it's running on my NAS). I get the issue, and am aware of systemd user services. It would be nice if there was a way to unify NixOS services and home-manager, so services defined here could also be run as systemd user level services from home-manager.
