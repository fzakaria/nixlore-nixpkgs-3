From: "disassembler" <disassembler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_nixcloud.email:_a_simple_yet_powerful_abstracti?= =?utf-8?q?on_for_a_basic_mailser=E2=80=A6?=
Date: Thu, 14 Sep 2017 14:53:18 +0000
Message-ID: <29366.c329507674@nixpkgs.nixlore.dev>
In-Reply-To: <29366@nixpkgs.nixlore.dev>
References: <29366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29366#issuecomment-329507674
X-GitHub-Login: disassembler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree with @Mic92 and @globin. It makes more sense to setup a vendor repository and give some instructions on how to add your vendor repository for people that want to use the additions. I could see allowing something like this into nixpkgs resulting in similar PR's with lots of edge cases of how a system *should* be setup from the point of view of the vendor. The problem then becomes maintaining that mess of extra code.
