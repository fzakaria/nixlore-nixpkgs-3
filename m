From: "TheNeikos" <TheNeikos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add MAINTAINERS file + associated policy / tools
Date: Thu, 07 Sep 2017 14:46:51 +0000
Message-ID: <13602.c327822398@nixpkgs.nixlore.dev>
In-Reply-To: <13602@nixpkgs.nixlore.dev>
References: <13602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13602#issuecomment-327822398
X-GitHub-Login: TheNeikos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat Regarding the typo fixes, one could look at how rust-lang/rust does it. They have two kinds of patches, 'real' patches and fixups. Fixups get batched and periodically run, removing pressure for such changes.
