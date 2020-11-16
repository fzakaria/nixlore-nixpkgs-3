From: "janvorli" <janvorli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Fix CoreCLR
Date: Mon, 16 Nov 2020 12:44:05 +0000
Message-ID: <25498.c727955286@nixpkgs.nixlore.dev>
In-Reply-To: <25498@nixpkgs.nixlore.dev>
References: <25498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25498#issuecomment-727955286
X-GitHub-Login: janvorli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As far as I know, it should work without network access. I believe the build in source-build repo would produce a source tarball and that's what you'd use for the build on your NixOS.
