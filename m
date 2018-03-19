From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Emscripten 1.37.16 to 1.37.36
Date: Mon, 19 Mar 2018 22:31:34 +0000
Message-ID: <37291.c374406080@nixpkgs.nixlore.dev>
In-Reply-To: <37291@nixpkgs.nixlore.dev>
References: <37291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37291#issuecomment-374406080
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@qknight I must say... emscripten seems awful requiring all this extra stuff per package. Let me or @ElvishJerricco if you are interested in leveraging the cross stuff and use LLVM directly to try to avoid needing such special-casing.
