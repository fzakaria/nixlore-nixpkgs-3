From: "akamaus" <akamaus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Fixing ue4 package
Date: Sun, 02 May 2021 18:09:43 +0000
Message-ID: <17162.c830848635@nixpkgs.nixlore.dev>
In-Reply-To: <17162@nixpkgs.nixlore.dev>
References: <17162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17162#issuecomment-830848635
X-GitHub-Login: akamaus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@yvt I tried building https://github.com/yvt/nixpkgs/commit/4fb92ef090a6d03743cdc8d3638fce3a4dda9278 by manually launching phases inside `nix-shell '<nixpkgs>' -A ue4`

Got a bunch of link errors: https://gist.github.com/akamaus/214f3eb07e5b75144094c7d60bcd5f50#file-ue-4-26-2-link-errors-L3118
You certainly don't have these issues, do you? Looks like some nondeterminism is involved.
