From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haproxy: 2.0.8 -> 2.0.10, addressing CVE-2019-19330
Date: Sun, 01 Dec 2019 20:53:27 +0000
Message-ID: <74787.c560157719@nixpkgs.nixlore.dev>
In-Reply-To: <74787@nixpkgs.nixlore.dev>
References: <74787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74787#issuecomment-560157719
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Upstream did the job, I would just bump to v1.9.13 on r19.09

Oh. Only just read this. I didn't think they had done a backport because I couldn't see stable releases tagged in their repo... but it turns out they keep stable branches in totally separate repos: https://git.haproxy.org/

ffs.
