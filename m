From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Networkd doesn't restart anymore on unit changes in 20.03
Date: Wed, 22 Apr 2020 18:21:36 +0000
Message-ID: <85800.c617948577@nixpkgs.nixlore.dev>
In-Reply-To: <85800@nixpkgs.nixlore.dev>
References: <85800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85800#issuecomment-617948577
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The only other affected service seems to be `datadog` https://github.com/NixOS/nixpkgs/pull/63103/files?file-filters%5B%5D=.nix#diff-05b73b65b3562a8474e78df934f044c2R228

I'll prepare a PR and a backport PR
