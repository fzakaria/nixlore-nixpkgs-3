From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arrow-cpp: fix build by using internal gtest
Date: Wed, 26 Dec 2018 14:34:26 +0000
Message-ID: <52928.c449974798@nixpkgs.nixlore.dev>
In-Reply-To: <52928@nixpkgs.nixlore.dev>
References: <52928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52928#issuecomment-449974798
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should not the `gtest` be added to `buildInputs`? So that [`FindGTest.cmake`](https://github.com/apache/arrow/blob/84fcb8239796d54378125e96be08439512fa5984/cpp/cmake_modules/FindGTest.cmake) can discover it?
