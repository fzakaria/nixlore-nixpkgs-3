From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GSConnect GNOME Shell extension unable to find typelib
Date: Fri, 05 Apr 2019 11:57:05 +0000
Message-ID: <40474.c480249045@nixpkgs.nixlore.dev>
In-Reply-To: <40474@nixpkgs.nixlore.dev>
References: <40474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40474#issuecomment-480249045
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was fixed in https://github.com/NixOS/nixpkgs/pull/47059.

`environment.systemPackages = [ pkgs.gnomeExtensions.gsconnect ];` should work.
