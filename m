From: "ChengCat" <ChengCat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Enabling IBus doesn't put ibus-setup in $PATH
Date: Fri, 10 Nov 2017 05:38:25 +0000
Message-ID: <30265.c343379735@nixpkgs.nixlore.dev>
In-Reply-To: <30265@nixpkgs.nixlore.dev>
References: <30265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30265#issuecomment-343379735
X-GitHub-Login: ChengCat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A proper fix should be disabling ibus in plasma-desktop by default. ibus and ibus-setup work together, and separating them seems a temporary hack to me.
