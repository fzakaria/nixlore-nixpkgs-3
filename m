From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add Wayland Support
Date: Sun, 07 Oct 2018 17:21:55 +0000
Message-ID: <5071.c427670388@nixpkgs.nixlore.dev>
In-Reply-To: <5071@nixpkgs.nixlore.dev>
References: <5071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5071#issuecomment-427670388
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aaronduino we're mostly missing out of the box support for gnome and plasma/kde at this point, applications that support wayland is mostly already build with wayland support. https://github.com/NixOS/nixpkgs/pull/44497 should add support for gnome (I plan to finish that after gnome-3.30 hits master).
