From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_=F0=9F=90=89=F0=9F=94=A5=F0=9F=92=80_(draft)_(W?= =?utf-8?q?IP)_wireguard:_allow_whole-internet_VPN_configuration_(do_not_m?= =?utf-8?q?erge)_=F0=9F=92=80=F0=9F=94=A5=F0=9F=90=89?=
Date: Sun, 11 Aug 2019 15:41:58 +0000
Message-ID: <66300.r273469195@nixpkgs.nixlore.dev>
In-Reply-To: <66300@nixpkgs.nixlore.dev>
References: <66300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66300#pullrequestreview-273469195
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

The change itself seems fine (apart from the comments already made). It's good that the solution is entirely opt-in as there are a lot of approaches to achieve something similar (with different up/downsides) and it still provides a simple solution for folks with less networking experience. :+1: :+1: 

Additionally there are two minor, non-blocking things I'd like to bring up:

* You explained how to use it pretty good in the commit message, however I think that it would be even better if this is mentioned in e.g. the NixOS manual to ensure that this information is easily accessible some years later :)

* I didn't try it yet, but do you think it would make sense to write a simple testcase for this (in addition to the two wireguard tests we already have)?

Reviewed-by: Ma27 <Ma27@users.noreply.github.com>
