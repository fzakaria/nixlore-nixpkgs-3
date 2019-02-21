From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libgcc: fix build on darwin
Date: Thu, 21 Feb 2019 15:41:17 +0000
Message-ID: <56116.r206376900@nixpkgs.nixlore.dev>
In-Reply-To: <56116@nixpkgs.nixlore.dev>
References: <56116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56116#pullrequestreview-206376900
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you make a gccStdenvNoLibs and pass that in instead? I'd like this to continue to serve as a foundation for better bootstrapping; i.e. it can be built before libc.
