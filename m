From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hugo: 0.49.2 -> 0.50
Date: Wed, 31 Oct 2018 17:43:37 +0000
Message-ID: <49525.c434782684@nixpkgs.nixlore.dev>
In-Reply-To: <49525@nixpkgs.nixlore.dev>
References: <49525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49525#issuecomment-434782684
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

aarch64 failure looks like a builder-specific issue (lack of resources), let's try again - it might work on a different builder.
@GrahamcOfBorg build hugo
