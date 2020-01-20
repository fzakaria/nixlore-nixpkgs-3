From: "johanot" <johanot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ceph: fixes
Date: Mon, 20 Jan 2020 17:10:13 +0000
Message-ID: <73187.c576363416@nixpkgs.nixlore.dev>
In-Reply-To: <73187@nixpkgs.nixlore.dev>
References: <73187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73187#issuecomment-576363416
X-GitHub-Login: johanot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> There's no ceph-volume, only ceph-mgr.

Hmm.. @flokli help me out. what am I missing here? Looks like 05590b3efdc9884de47faaac8db3711103386705 cannibalized the `ceph-volume` and `ceph-volume-systemd` binaries? was that intentional?
