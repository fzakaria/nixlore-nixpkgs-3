From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Staging next
Date: Tue, 13 Aug 2019 21:01:38 +0000
Message-ID: <66381.c521007623@nixpkgs.nixlore.dev>
In-Reply-To: <66381@nixpkgs.nixlore.dev>
References: <66381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66381#issuecomment-521007623
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately I can't seem to reproduce that locally. (both on 10.12 and 10.14)

```
[175/180] CompileC: String.subproj/CFRegularExpression.c
[176/180] CompileC: String.subproj/CFRunArray.c
[177/180] CompileC: URL.subproj/CFURL.c
[178/180] CompileC: String.subproj/CFString.c
[179/180] CompileC: Base.subproj/CFKnownLocations.c
[180/180] Link: Build/CoreFoundation/libCoreFoundation.dylib
ld: warning: directory not found for option '-L../bootstrap/x86_64-apple-darwin/usr/lib'
ld: warning: undefined base symbol '__TMC15SwiftFoundation19_NSCFConstantString' for alias '___CFConstantStringClassReference'
installing
post-installation fixup
strip is /nix/store/68cs638458sifx94qila1xwpbmw88yrq-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/0y4lhd3n4dq1v4771p703jcxrbwcg4i1-swift-corefoundation
warning: rewriting hashes in '/nix/store/lpgv4agfpz7p08pnvp63n20k7ffhhznq-swift-corefoundation'; cross fingers
/nix/store/lpgv4agfpz7p08pnvp63n20k7ffhhznq-swift-corefoundation
```
