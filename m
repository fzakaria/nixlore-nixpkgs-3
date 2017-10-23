From: "obadz" <obadz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/xl2tpd: add the xl2tpOptions
Date: Mon, 23 Oct 2017 12:06:14 +0000
Message-ID: <30677.c338637681@nixpkgs.nixlore.dev>
In-Reply-To: <30677@nixpkgs.nixlore.dev>
References: <30677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30677#issuecomment-338637681
X-GitHub-Login: obadz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes networkmanager lives outside of nix. If you want to avoid that you'll need to do this from a module indeed.

This module was meant to configure the server side. Not sure whether client version should be another module or same module with different options. My first guess would be separate module but feel free to propose what you feel is best.
