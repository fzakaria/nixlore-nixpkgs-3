From: "teutat3s" <teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] element-web-unwrapped, element-desktop: 1.12.33 -> 1.12.38
Date: Mon, 23 Nov 2026 22:03:11 +0000
Message-ID: <592161.c7115262174@nixpkgs.nixlore.dev>
In-Reply-To: <592161@nixpkgs.nixlore.dev>
References: <592161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592161#issuecomment-7115262174
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261123220311.YFFAZghuCjf6JAT3gpPCY9lhFjHcB8OtkW6P-WsDdZg@z>

@bjornfor See PR description:
> Update seshat-node to 6.01 (https://github.com/matrix-org/seshat/commit/d1e66b56712597e38246d9122630a9fa6b97e32b because it fixes the Cargo.lock).

I tried bumping to 6.0.1 first, tried to make it build and failed, then saw there were Cargo.lock fixes in upstream's main branch and used the latest commit.
