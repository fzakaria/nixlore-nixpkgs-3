From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_nixcloud.email:_a_simple_yet_powerful_abstracti?= =?utf-8?q?on_for_a_basic_mailser=E2=80=A6?=
Date: Thu, 14 Sep 2017 15:24:51 +0000
Message-ID: <29366.r62789010@nixpkgs.nixlore.dev>
In-Reply-To: <29366@nixpkgs.nixlore.dev>
References: <29366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29366#pullrequestreview-62789010
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have mixed feelings about this PR. On one hand, it is clearly useful. On the other hand, I'd rather see the modules of the services this ties together improved to the point where having such an integration module is no longer necessary. It feels like this code is adding complexity to Nixpkgs rather than reducing it, i.e. changes to postfix etc. now have the potential to break the installation of users of this code in ways that the person making the change cannot easily foresee. 

Anyhow, this is a difficult topic and I'm undecided about whether to merge this PR or not.
