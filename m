From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: clang doesn't provide symlink from gcc to clang
Date: Mon, 28 Aug 2017 21:44:19 +0000
Message-ID: <28647.c325491872@nixpkgs.nixlore.dev>
In-Reply-To: <28647@nixpkgs.nixlore.dev>
References: <28647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28647#issuecomment-325491872
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It should be respecting the CC variable:

https://github.com/ldc-developers/ldc/blob/f4038aab7c57fd8e869d56640b393309b61a5112/driver/tool.cpp#L25-L72
