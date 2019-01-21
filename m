From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gtk{2,3}-x11 fails to build on Darwin
Date: Mon, 21 Jan 2019 15:55:57 +0000
Message-ID: <54424.c456120510@nixpkgs.nixlore.dev>
In-Reply-To: <54424@nixpkgs.nixlore.dev>
References: <54424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54424#issuecomment-456120510
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Probably caused by https://github.com/NixOS/nixpkgs/pull/54007. First failure happened with [this diff](https://hydra.nixos.org/api/scmdiff?rev1=5e6ae9b6a51a1ab4a182b23f5bc883e4ae7f6692&uri=https%3A%2F%2Fgithub.com%2FNixOS%2Fnixpkgs.git&branch=&rev2=eebeb363dadae5b62b312016b4bae400fe2b3a25&type=git).
