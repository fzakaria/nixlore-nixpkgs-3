From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] rust: 1.99.1 -> 1.100.0
Date: Thu, 24 Dec 2026 16:44:58 +0000
Message-ID: <586088.c8039934381@nixpkgs.nixlore.dev>
In-Reply-To: <586088@nixpkgs.nixlore.dev>
References: <586088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586088#issuecomment-8039934381
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`sequoia-sq` tests now fail to run (known upstream as https://gitlab.com/sequoia-pgp/sequoia-sq/-/work_items/677 ). Proposed disabling tests as:
- https://github.com/NixOS/nixpkgs/pull/606973
