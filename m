From: "obadz" <obadz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Update and improve Mono
Date: Sun, 23 Dec 2018 01:19:19 +0000
Message-ID: <23295.c449607751@nixpkgs.nixlore.dev>
In-Reply-To: <23295@nixpkgs.nixlore.dev>
References: <23295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23295#issuecomment-449607751
X-GitHub-Login: obadz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some parts of this are superseded by #52712 but there are some cool things in here such as:

* Bundled LLVM: 3.4svn-mono-f9b1a74368 -> 3.6-mono-2017-02-15
* Build reference assemblies from source (essentially Mono 3.12.1 stripped from actual method bodies).
* Some Darwin work
