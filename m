From: "bnikolic" <bnikolic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cc-wrapper: allow compilers to specify unsupported hardening modes
Date: Tue, 02 Jan 2018 15:38:09 +0000
Message-ID: <29483.c354793818@nixpkgs.nixlore.dev>
In-Reply-To: <29483@nixpkgs.nixlore.dev>
References: <29483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29483#issuecomment-354793818
X-GitHub-Login: bnikolic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ericson2314 agreed, would be useful for various cross compiling situations. 

Ideally the compiler toolchains should be inteligently ignoring the hardening flags but they don't seem to do that. So hardening should fall into a category of non-functional build attributes where the builders should try to do as many of that as possible but ignore any which can not be achieved.
