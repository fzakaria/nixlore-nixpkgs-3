From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iputils: 20190324 -> 20190515
Date: Wed, 15 May 2019 22:29:12 +0000
Message-ID: <61555.c492847519@nixpkgs.nixlore.dev>
In-Reply-To: <61555@nixpkgs.nixlore.dev>
References: <61555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61555#issuecomment-492847519
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

:heart: -- musl build is less convenient now that we have systemd as a dep for iputils, but it's optional and not used for anything we want from iputils AFAIK so not problematic.  (more concretely: musl build looks good but was done by dropping systemd dep).
