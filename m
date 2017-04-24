From: "armijnhemel" <armijnhemel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ucommon: 6.3.1 -> 7.0.0
Date: Mon, 24 Apr 2017 11:06:12 +0000
Message-ID: <25161.c296620687@nixpkgs.nixlore.dev>
In-Reply-To: <25161@nixpkgs.nixlore.dev>
References: <25161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25161#issuecomment-296620687
X-GitHub-Login: armijnhemel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, I know, latest sipwitch needs ucommon 7.0.0:

libsipwitch.pc:Requires: ucommon >= 7.0.0
PKGBUILD:depends=('ucommon>=7.0.0' 'avahi' 'libeXosip2' 'pkgconfig')
sipwitch.spec:BuildRequires:  ucommon-devel >= 7.0.0
