From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] locate: option includeStore
Date: Mon, 03 Aug 2015 12:05:58 +0000
Message-ID: <8036.c127211223@nixpkgs.nixlore.dev>
In-Reply-To: <8036@nixpkgs.nixlore.dev>
References: <8036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8036#issuecomment-127211223
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Profpatsch the former, there should be a variable holding the nix store path. Using `/nix/store` hardcoded is broken for custom installations.
