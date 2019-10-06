From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/zfs: Enable trim by default
Date: Sun, 06 Oct 2019 22:21:48 +0000
Message-ID: <69672.c538793932@nixpkgs.nixlore.dev>
In-Reply-To: <69672@nixpkgs.nixlore.dev>
References: <69672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69672#issuecomment-538793932
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I *think* this PR might have enabled zpool-trim on all systems regardless of whether they use ZFS. I just received a monitoring alert from all my NixOS machines saying that zpool-trim.service had failed execution :-)
