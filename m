From: "YorikSar" <YorikSar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't build 18.03 GCE image on 17.09 system
Date: Wed, 07 Mar 2018 16:52:11 +0000
Message-ID: <36417.c371204307@nixpkgs.nixlore.dev>
In-Reply-To: <36417@nixpkgs.nixlore.dev>
References: <36417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36417#issuecomment-371204307
X-GitHub-Login: YorikSar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat So... Is it ok to not be able to build latest images on current stable version of NixOS? How is this issue different from #36268?

But anyhow, it seems all we need is to somehow get `.attrs.json` content for `closureInfo` from nix-1.x externally. Can't it be done using some `nix-store` magic?
