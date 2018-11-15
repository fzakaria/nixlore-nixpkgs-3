From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cmake: add ctest support to setup hook
Date: Thu, 15 Nov 2018 20:54:06 +0000
Message-ID: <50323.c439186354@nixpkgs.nixlore.dev>
In-Reply-To: <50323@nixpkgs.nixlore.dev>
References: <50323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50323#issuecomment-439186354
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We really only support one backend in makefile, right now. According to this doc, "make test" should already work:

https://gitlab.kitware.com/cmake/community/wikis/doc/ctest/Testing-With-CTest#simple-testing

Do you have any specific packages where tests are not being run right now when they should be?
