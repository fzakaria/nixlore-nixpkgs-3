From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rocksdb: 6.4.6 -> 6.6.4
Date: Wed, 18 Mar 2020 03:03:02 +0000
Message-ID: <82690.c600400536@nixpkgs.nixlore.dev>
In-Reply-To: <82690@nixpkgs.nixlore.dev>
References: <82690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82690#issuecomment-600400536
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That is probably not related to `rocksdb`.

Actually, looks like it is: Cherry-picking this PR on top of current `staging` commit 16516cec8235a7f1ac63a668ee626534a39d481c (where `sortmerna` builds) makes the build break!
