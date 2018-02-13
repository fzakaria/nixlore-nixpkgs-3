From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] racket-minimal: init at 6.12.0 (same as racket)
Date: Tue, 13 Feb 2018 09:59:45 +0000
Message-ID: <34801.c365213192@nixpkgs.nixlore.dev>
In-Reply-To: <34801@nixpkgs.nixlore.dev>
References: <34801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34801#issuecomment-365213192
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

racket-minimal should also override `meta.platforms` to include darwin. Otherwise it will be also marked as broken on hydra. It would be also interesting to see if `aarch64` is supported for that build.
