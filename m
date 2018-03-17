From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] poppler: fix build on Darwin
Date: Sat, 17 Mar 2018 21:10:44 +0000
Message-ID: <35667.c373952878@nixpkgs.nixlore.dev>
In-Reply-To: <35667@nixpkgs.nixlore.dev>
References: <35667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35667#issuecomment-373952878
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Weird, Poppler is setting [`CXX_STANDARD`](https://cmake.org/cmake/help/v3.1/prop_tgt/CXX_STANDARD.html) variable:

https://cgit.freedesktop.org/poppler/poppler/tree/CMakeLists.txt?id=poppler-0.62.0#n37
