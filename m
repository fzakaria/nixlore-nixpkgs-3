From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] WIP: treewide: Always prefix compilers
Date: Tue, 07 Aug 2018 02:06:19 +0000
Message-ID: <44583.c410909120@nixpkgs.nixlore.dev>
In-Reply-To: <44583@nixpkgs.nixlore.dev>
References: <44583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44583#issuecomment-410909120
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@LnL7 actually wrapped binaries are always prefixed with this PR. But I could make `targetPrefix` a parameter. `inPrefix` is added because GCC will be prefixed on the inside but Clang won't be, but yes they can be varied independently in principle.
