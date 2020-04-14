From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: Enable `CONFIG_NET_DROP_MONITOR` by default
Date: Tue, 14 Apr 2020 14:40:55 +0000
Message-ID: <85119.c613483031@nixpkgs.nixlore.dev>
In-Reply-To: <85119@nixpkgs.nixlore.dev>
References: <85119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85119#issuecomment-613483031
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@NeQuissimus 

> I assume this is going to work with all kernels we currently have?

Yes:

According to https://cateee.net/lkddb/web-lkddb/NET_DROP_MONITOR.html, `NET_DROP_MONITOR` was introduced in Linux `2.6.30` under `CONFIG_EXPERIMENTAL`, and promoted to non-experimental in Linux `3.5`. The oldest kernel we have is `4.*`.
