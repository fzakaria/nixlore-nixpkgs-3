From: "jagajaga" <jagajaga@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Remove `rust=rustc` alias
Date: Sun, 11 Jan 2015 15:10:06 +0000
Message-ID: <5681.c69497547@nixpkgs.nixlore.dev>
In-Reply-To: <5681@nixpkgs.nixlore.dev>
References: <5681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5681#issuecomment-69497547
X-GitHub-Login: jagajaga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Indeed it's a useless one, because `src` is not a `buildInput` itself.
Please remove it.
