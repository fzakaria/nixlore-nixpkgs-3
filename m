From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libreswan: 3.18 -> 3.29, addressing CVE-2019-12312 & CVE-2019-10155
Date: Wed, 18 Dec 2019 18:04:17 +0000
Message-ID: <75186.c567144863@nixpkgs.nixlore.dev>
In-Reply-To: <75186@nixpkgs.nixlore.dev>
References: <75186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75186#issuecomment-567144863
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What should we do regarding 19.09? I don't feel comfortable backporting the patch to 3.18 - a lot of code around this area has changed between the two versions.. but it's also quite a big bump. It's "only" a null pointer dereference, but debian seem to have classed it "grave".
