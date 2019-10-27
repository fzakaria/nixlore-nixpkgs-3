From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/ceph: Rename old ceph test and add new multi-node test
Date: Sun, 27 Oct 2019 14:25:16 +0000
Message-ID: <72094.r307575530@nixpkgs.nixlore.dev>
In-Reply-To: <72094@nixpkgs.nixlore.dev>
References: <72094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72094#pullrequestreview-307575530
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This looks great, however I think I'd like if we could collect all the UUIDs and daemon numbers/names in some dataset and stop repeating them throughout the testScript and config. :)
