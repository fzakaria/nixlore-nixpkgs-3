From: "binarin" <binarin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] procps: enable systemd support when available
Date: Fri, 20 Jul 2018 10:04:06 +0000
Message-ID: <43817.c406554103@nixpkgs.nixlore.dev>
In-Reply-To: <43817@nixpkgs.nixlore.dev>
References: <43817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43817#issuecomment-406554103
X-GitHub-Login: binarin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know how to investigate that `fetchurl`/bootstrap issue. So for now I've made this option available only by explicit request, so that https://github.com/NixOS/nixpkgs/pull/34265 can move forward.
