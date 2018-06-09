From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Failing nixos.tests.gnome3 tests block channel update
Date: Sat, 09 Jun 2018 16:34:31 +0000
Message-ID: <41616.c395982377@nixpkgs.nixlore.dev>
In-Reply-To: <41616@nixpkgs.nixlore.dev>
References: <41616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41616#issuecomment-395982377
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Totem blocks gnome-control-center via cheese. The error should have been fixed by https://github.com/NixOS/nixpkgs/commit/be17bccf38a2e5a5701115e15adf7ed5c585ac7d. We might need to disable the vala plug-ins as upstream suggests.
