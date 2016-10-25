From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boost: support for libcxx and specific clang version
Date: Tue, 25 Oct 2016 12:41:56 +0000
Message-ID: <19834.c256023582@nixpkgs.nixlore.dev>
In-Reply-To: <19834@nixpkgs.nixlore.dev>
References: <19834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19834#issuecomment-256023582
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cc @shlevy who I think made `libcxxStdenv`. The obvious thing would be to make a `libcxx38Stdenv` and so on, but ideally we'd factor that stuff out a bit more. For example, `clangStdenv` is just `llvmPackages.stdenv`, but `libcxxStdenv` doesn't appear to have a similar analog.

Also, it'd help us help you if you said how it fails 😄
