From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: build-fhs-env: upgrade path from "pkgs" to "targetPkgs"?
Date: Tue, 10 Nov 2015 19:53:14 +0000
Message-ID: <10944.c155547452@nixpkgs.nixlore.dev>
In-Reply-To: <10944@nixpkgs.nixlore.dev>
References: <10944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10944#issuecomment-155547452
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess this is a bug, we indeed need to change this to `lib64`.
