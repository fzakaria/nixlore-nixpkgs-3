From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/60] Add service module and test for Taskserver
Date: Tue, 05 Apr 2016 20:26:08 +0000
Message-ID: <14476.c205976972@nixpkgs.nixlore.dev>
In-Reply-To: <14476@nixpkgs.nixlore.dev>
References: <14476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14476#issuecomment-205976972
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `nixos-taskserver` is there for setting up the CA needed for Taskserver in conjunction with declarative users. At first I added it solely for specifying users/groups declaratively but thought it would be a good idea to expose it to `systemPackages` as well, so if someone doesn't want to do that he/she doesn't need to copy & paste together a bunch of different store paths.
