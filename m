From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel: fix darwin
Date: Tue, 26 Jun 2018 16:20:32 +0000
Message-ID: <42609.c400374365@nixpkgs.nixlore.dev>
In-Reply-To: <42609@nixpkgs.nixlore.dev>
References: <42609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42609#issuecomment-400374365
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is there a way I can trigger builds on hydra or is there a darwin NixOS image I can install in VM to test some changes? It's possible we can avoid the use of `xcrun` by calling directly to clang or other tools as noted in 

https://github.com/uri-canva/nixpkgs/blob/7ceafa575a06880ad6d2e8328a4ec986bb7db1e0/doc/platform-notes.xml#L63

I can also try out using `xcbuild`, but I still would need a way to test the changes.
