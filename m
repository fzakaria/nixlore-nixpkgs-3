From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] victoriametrics: 1.34.5 -> 1.34.7
Date: Tue, 14 Apr 2020 13:13:03 +0000
Message-ID: <85109.c613434613@nixpkgs.nixlore.dev>
In-Reply-To: <85109@nixpkgs.nixlore.dev>
References: <85109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85109#issuecomment-613434613
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`buildGoPackage` is preferred when upstream vendorizes its dependencies. See also https://github.com/NixOS/nixpkgs/issues/84826
