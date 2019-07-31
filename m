From: "lejonet" <lejonet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ceph: 12.2.7 -> 14.2.1
Date: Wed, 31 Jul 2019 17:11:33 +0000
Message-ID: <65470.c516938481@nixpkgs.nixlore.dev>
In-Reply-To: <65470@nixpkgs.nixlore.dev>
References: <65470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65470#issuecomment-516938481
X-GitHub-Login: lejonet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since 14.2.0, they've broken out the dashboard to its own package. So we shouldn't need to have to have anything to do with it in the ceph build henceforth. (reference: "Also, the Ceph Dashboard is now split into its own package named
ceph-mgr-dashboard." [1](https://ceph.com/releases/v14-2-0-nautilus-released/))

I'm actually going to prime and install a new ceph node this weekend, I'll do it with this PR to give it some more testing.
