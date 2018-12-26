From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arrow-cpp: fix build by using internal gtest
Date: Wed, 26 Dec 2018 15:15:27 +0000
Message-ID: <52928.c449979978@nixpkgs.nixlore.dev>
In-Reply-To: <52928@nixpkgs.nixlore.dev>
References: <52928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52928#issuecomment-449979978
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried patching gtest and it now produces correct config files but the correct version is still not used, I am not sure where does the gtest 1.8.0 come from https://github.com/jtojnar/nixpkgs/pull/new/gtest
