From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Failing nixos.tests.gnome3 tests block channel update
Date: Fri, 08 Jun 2018 11:20:37 +0000
Message-ID: <41616.c395731415@nixpkgs.nixlore.dev>
In-Reply-To: <41616@nixpkgs.nixlore.dev>
References: <41616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41616#issuecomment-395731415
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The session starts normally in VM, not sure why the tests fail. Possibly some `XAuthority` shenanigans like in https://github.com/NixOS/nixpkgs/issues/37642 cc @xeji @hedning @pbogdan
