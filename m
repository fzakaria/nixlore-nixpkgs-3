From: "lukeadams" <lukeadams@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tensorflow: add a binary wheel release for Darwin
Date: Fri, 16 Mar 2018 23:32:54 +0000
Message-ID: <37044.c373871887@nixpkgs.nixlore.dev>
In-Reply-To: <37044@nixpkgs.nixlore.dev>
References: <37044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37044#issuecomment-373871887
X-GitHub-Login: lukeadams
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@abbradar I just got bazel building on Darwin! I'll have a pr up soon. The main issue was BUILD files occasionally invoking CC instead of CXX for c++ files on darwin. Buuutt that doesn't mean it's working well enough to build tf, which I'm testing right now.
https://user-images.githubusercontent.com/3508077/37548795-633251b8-2948-11e8-973c-1acc97861dd9.png
