From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] julia: 1.0.0 -> 1.0.1
Date: Wed, 17 Oct 2018 17:33:36 +0000
Message-ID: <48191.c430719294@nixpkgs.nixlore.dev>
In-Reply-To: <48191@nixpkgs.nixlore.dev>
References: <48191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48191#issuecomment-430719294
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`openblasCompat` provides the LP64 version of openblas. However, `arpack` is build against `openblas` with an ILP64 interface. Could that be a problem here?
