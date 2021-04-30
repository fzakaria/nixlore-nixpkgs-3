From: "yvt" <yvt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Fixing ue4 package
Date: Fri, 30 Apr 2021 12:31:13 +0000
Message-ID: <17162.c830061264@nixpkgs.nixlore.dev>
In-Reply-To: <17162@nixpkgs.nixlore.dev>
References: <17162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17162#issuecomment-830061264
X-GitHub-Login: yvt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed the splash screen: https://github.com/yvt/nixpkgs/commit/4fb92ef090a6d03743cdc8d3638fce3a4dda9278 (Help still wanted for the rpaths of `UE4Edtior`.)

@akamaus Yes, I have updated `cdn-deps.nix` by running `generate-expr-from-cdn.sh`. It seems to change a lot between releases.
