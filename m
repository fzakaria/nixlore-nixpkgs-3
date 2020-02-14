From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libclc: 2017-11-29 -> 2019-06-09
Date: Fri, 14 Feb 2020 16:11:50 +0000
Message-ID: <62890.c586356181@nixpkgs.nixlore.dev>
In-Reply-To: <62890@nixpkgs.nixlore.dev>
References: <62890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62890#issuecomment-586356181
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems a bit suspicious to use wrapped `bin/clang++` and unwrapped `bin/clang`, but if it seems to work, it's surely better than a package that doesn't even build.
