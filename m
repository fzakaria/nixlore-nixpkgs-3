From: "mmahut" <mmahut@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] anki: 2.1.11 -> 2.1.14
Date: Fri, 30 Aug 2019 08:45:35 +0000
Message-ID: <67738.c526517284@nixpkgs.nixlore.dev>
In-Reply-To: <67738@nixpkgs.nixlore.dev>
References: <67738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67738#issuecomment-526517284
X-GitHub-Login: mmahut
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fails to rebuild on ``darwin``:

```In file included from /private/tmp/nix-build-qtwebengine-5.11.3.drv-0/qtwebengine-everywhere-src-5.11.3/src/3rdparty/chromium/base/mac/mac_util.mm:23:
/private/tmp/nix-build-qtwebengine-5.11.3.drv-0/qtwebengine-everywhere-src-5.11.3/src/3rdparty/chromium/base/mac/sdk_forward_declarations.h:51:3: error: redefinition of enumerator 'NSSpringLoadingHighlightEmphasized'
  NSSpringLoadingHighlightEmphasized```
