From: "andrewrk" <andrewrk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvm: init 5.0
Date: Tue, 19 Sep 2017 14:30:58 +0000
Message-ID: <29541.c330558483@nixpkgs.nixlore.dev>
In-Reply-To: <29541@nixpkgs.nixlore.dev>
References: <29541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29541#issuecomment-330558483
X-GitHub-Login: andrewrk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Users of the C++ API however are likely to break, although AFAIK the changes there are somewhat minor conceptually but still require attention.

Users of the C++ API ([myself being one of them](http://ziglang.org/)) should lock in to a specific major version.

That said, I agree with your synopsis above about getting into 17.09.
