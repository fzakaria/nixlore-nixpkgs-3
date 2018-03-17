From: "garbas" <garbas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd: add option for cgroup accounting
Date: Sat, 17 Mar 2018 21:22:03 +0000
Message-ID: <36772.r104778678@nixpkgs.nixlore.dev>
In-Reply-To: <36772@nixpkgs.nixlore.dev>
References: <36772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36772#pullrequestreview-104778678
X-GitHub-Login: garbas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

:+1: for the option. This is something everybody using nixos for desktop should enable. but for servers it should be false since it comes with a bit of performance hit. For this reason I would like to change the default value to false.
