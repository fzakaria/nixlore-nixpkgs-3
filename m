From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode: 1.36.1 -> 1.37.0
Date: Fri, 09 Aug 2019 13:05:07 +0000
Message-ID: <66374.c519911480@nixpkgs.nixlore.dev>
In-Reply-To: <66374@nixpkgs.nixlore.dev>
References: <66374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66374#issuecomment-519911480
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

VSCodium seems to have an issue [1]. Oddly, there is a release for `1.999.0` which is from a month ago. Anyway confirmed the `x86_64` hash. The hash I got for `darwin` was `1is04anvhl2b354h5w7i5qi7ixhzna277f7xdy4qj9gjby6zydc6` using `nix-universal-prefetch fetchurl --url "https://vscode-update.azurewebsites.net/1.37.0/darwin/stable"`.

[1] https://github.com/VSCodium/vscodium/issues/235
