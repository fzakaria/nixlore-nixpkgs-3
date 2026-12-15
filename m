From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] speakeasy-cli: 1.806.0 -> 1.814.2
Date: Tue, 15 Dec 2026 15:41:01 +0000
Message-ID: <590473.c7740532869@nixpkgs.nixlore.dev>
In-Reply-To: <590473@nixpkgs.nixlore.dev>
References: <590473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590473#issuecomment-7740532869
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The build failure for aarch64-linux is because it is calling bash which the builder doesn't exist anymore.
