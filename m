From: "chrissound" <chrissound@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: After upgrade to 18.09 - intero fails to execute - possibly due to glibc
Date: Tue, 01 Jan 2019 11:16:52 +0000
Message-ID: <53129.c450722983@nixpkgs.nixlore.dev>
In-Reply-To: <53129@nixpkgs.nixlore.dev>
References: <53129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53129#issuecomment-450722983
X-GitHub-Login: chrissound
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upgraded the intero emacs packages and it now works... Not really sure what the issue was. Even after rolling back to 18.03 the issue remained.

Possibly I incorrectly modified the stack.yaml's `nix` `packages` by mistake.
