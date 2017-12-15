From: "lukeadams" <lukeadams@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] edk2: 2014-12-10 -> 2017-12-05
Date: Fri, 15 Dec 2017 23:51:08 +0000
Message-ID: <32724.c352140119@nixpkgs.nixlore.dev>
In-Reply-To: <32724@nixpkgs.nixlore.dev>
References: <32724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32724#issuecomment-352140119
X-GitHub-Login: lukeadams
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm applying https://github.com/tianocore/edk2/commit/9e2a8e928995c3b1bb664b73fd59785055c6b5f6 to my server to fix hosting of MacOS when using ovmf. This patch won't be backported into UDK2017 so it may be helpful to include this patch for NixOS users
