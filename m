From: "d-xo" <d-xo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos-containers: fix atomic restart
Date: Wed, 19 Feb 2020 10:54:25 +0000
Message-ID: <80169.c588160472@nixpkgs.nixlore.dev>
In-Reply-To: <80169@nixpkgs.nixlore.dev>
References: <80169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80169#issuecomment-588160472
X-GitHub-Login: d-xo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tested this locally and can confirm that it fixes the regression of https://github.com/NixOS/nixpkgs/issues/6212 introduced in https://github.com/NixOS/nixpkgs/commit/90a3908ec333a47232b520d8f5c7f2680f348fea.
