From: "masaeedu" <masaeedu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kubernetes.el fails to build
Date: Sat, 08 Jun 2019 21:54:49 +0000
Message-ID: <62834.c500167734@nixpkgs.nixlore.dev>
In-Reply-To: <62834@nixpkgs.nixlore.dev>
References: <62834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/62834#issuecomment-500167734
X-GitHub-Login: masaeedu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seeing this while trying to build a totally unrelated package (`ghc`) as well. In my case the workaround was to add `git` as a `buildInput` explicitly using `overrideAttrs`, but I don't have any idea how this used to work before.
