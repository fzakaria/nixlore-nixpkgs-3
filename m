From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: quassel-daemon unnecessary dependencies
Date: Thu, 20 Dec 2018 18:33:49 +0000
Message-ID: <52583.c449093910@nixpkgs.nixlore.dev>
In-Reply-To: <52583@nixpkgs.nixlore.dev>
References: <52583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/52583#issuecomment-449093910
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nevermind, qt5-base is an indirect dependency of the quassel-core package on ArchLinux. Still, it doesn't pull in quite as much unnecessary things.
