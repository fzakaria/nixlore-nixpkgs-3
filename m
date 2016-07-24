From: "bennofs" <bennofs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fix nixos-version --hash when building from git
Date: Sun, 24 Jul 2016 17:17:22 +0000
Message-ID: <17218.c234789615@nixpkgs.nixlore.dev>
In-Reply-To: <17218@nixpkgs.nixlore.dev>
References: <17218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17218#issuecomment-234789615
X-GitHub-Login: bennofs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Profpatsch I think that using the long hash for `--version` is a change that should be implemented in a separate PR and I do not feel strongly about it. Keep in mind that the current version will also use a hash as long as required to be _unamiguous in the current repo_ (which means that checking out the hash in the repo that you built from always works, but they might still get ambiguous in newer repository checkouts)
