From: "vrthra" <vrthra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [WIP] dateutil: 2.5.3 -> 2.6.0
Date: Sun, 19 Feb 2017 23:41:33 +0000
Message-ID: <22870.c280959755@nixpkgs.nixlore.dev>
In-Reply-To: <22870@nixpkgs.nixlore.dev>
References: <22870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22870#issuecomment-280959755
X-GitHub-Login: vrthra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The commit `88144373a738fa3a88712cbd11c486c71e834f70` fails on `cairocffi` eventhough the commit should have been idempotent. Hence, `cairocffi` is broken.
