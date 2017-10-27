From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libvirt-python: 3.6.0 -> 3.8.0
Date: Fri, 27 Oct 2017 13:43:32 +0000
Message-ID: <30862.c339975126@nixpkgs.nixlore.dev>
In-Reply-To: <30862@nixpkgs.nixlore.dev>
References: <30862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30862#issuecomment-339975126
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LGTM. This fixes everyone on `channels/nixos-unstable` that is using libvirt since the current HEAD there is broken due to the assertion in the python module.
