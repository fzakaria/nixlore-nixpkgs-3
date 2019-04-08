From: "averelld" <averelld@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python37Packages.jupyterlab_server: 0.2.0 -> 0.3.0
Date: Mon, 08 Apr 2019 19:20:15 +0000
Message-ID: <58799.c480970636@nixpkgs.nixlore.dev>
In-Reply-To: <58799@nixpkgs.nixlore.dev>
References: <58799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58799#issuecomment-480970636
X-GitHub-Login: averelld
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This update breaks jupyterlab, the latest pypi release still requires <0.3.0 (github master would be compatible, but there is no newer stable release). Probably best to revert until then?
