From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docs/python: document builders using doInstallCheck and not doCheck
Date: Sun, 26 Apr 2020 14:23:01 +0000
Message-ID: <86051.c619559283@nixpkgs.nixlore.dev>
In-Reply-To: <86051@nixpkgs.nixlore.dev>
References: <86051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86051#issuecomment-619559283
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The fact python derivations has their own `overrideAttrs` method is totally new to me. Perhaps this should be present in the FAQ as well. Besides, in the examples of the very same document, `overrideAttrs` is used:

https://github.com/NixOS/nixpkgs/blob/2b00b20478b4a9159380afa2045096fb2fb1b050/doc/languages-frameworks/python.section.md#L1249-L1254
