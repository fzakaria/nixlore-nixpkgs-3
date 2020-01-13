From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Backport: Ceph 14.2.6
Date: Mon, 13 Jan 2020 20:05:43 +0000
Message-ID: <77605.c573846044@nixpkgs.nixlore.dev>
In-Reply-To: <77605@nixpkgs.nixlore.dev>
References: <77605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77605#issuecomment-573846044
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, I brought the minimal amount of test cherry picks into this branch in order to get things passing. i also hand-crafted a equivalent fixup for 3 osds required by this version of Ceph, but for the perl framework.
