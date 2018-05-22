From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: flex does not install libfl.{a,so}
Date: Tue, 22 May 2018 12:05:03 +0000
Message-ID: <40918.c390965723@nixpkgs.nixlore.dev>
In-Reply-To: <40918@nixpkgs.nixlore.dev>
References: <40918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40918#issuecomment-390965723
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can't reproduce:

````
$ find $(nix-build -A flex)/lib
/nix/store/ppn0x6csda68xjrwqq9jinlr939x8fr6-flex-2.6.4/lib
/nix/store/ppn0x6csda68xjrwqq9jinlr939x8fr6-flex-2.6.4/lib/libfl.so.2
/nix/store/ppn0x6csda68xjrwqq9jinlr939x8fr6-flex-2.6.4/lib/libfl.so.2.0.0
/nix/store/ppn0x6csda68xjrwqq9jinlr939x8fr6-flex-2.6.4/lib/libfl.la
/nix/store/ppn0x6csda68xjrwqq9jinlr939x8fr6-flex-2.6.4/lib/libfl.so
````
