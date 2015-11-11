From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: build-fhs-env: upgrade path from "pkgs" to "targetPkgs"?
Date: Wed, 11 Nov 2015 00:55:51 +0000
Message-ID: <10944.c155616710@nixpkgs.nixlore.dev>
In-Reply-To: <10944@nixpkgs.nixlore.dev>
References: <10944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10944#issuecomment-155616710
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

BTW, if you don't really need a multiarch environment, you can pass `multiPkgs = null`.
