From: "xbreak" <xbreak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Qt5: qtdeclarative pkg-config missing an include path
Date: Wed, 29 Apr 2020 07:30:54 +0000
Message-ID: <52457.c621036449@nixpkgs.nixlore.dev>
In-Reply-To: <52457@nixpkgs.nixlore.dev>
References: <52457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/52457#issuecomment-621036449
X-GitHub-Login: xbreak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ran into this problem as well while moc-ing.
Note that the Qt Headers themselves mainly use the include form `<QTMODULE/QTHEADER>` so Qt itself expects the include path `$prefix/include`.

Is this an upstream issue?
