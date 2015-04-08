From: "wizeman" <wizeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Infinite recursion due to `lib/modules.nix` changes
Date: Wed, 08 Apr 2015 16:43:03 +0000
Message-ID: <7250.c90970910@nixpkgs.nixlore.dev>
In-Reply-To: <7250@nixpkgs.nixlore.dev>
References: <7250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7250#issuecomment-90970910
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@KaiSforza Have you read about the non-backwards compatible changes in #6794 (in the top comment)?

I was bit by the same issue but I solved it after I applied the fixes mentioned there (specifically, the fixes mentioned in the section `mkOption, mkIf`).
