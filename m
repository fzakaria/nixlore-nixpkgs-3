From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixpkgs manual: add a section about passthru
Date: Thu, 21 Jan 2016 16:11:10 +0000
Message-ID: <12524.c173619871@nixpkgs.nixlore.dev>
In-Reply-To: <12524@nixpkgs.nixlore.dev>
References: <12524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12524#issuecomment-173619871
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@abbradar the only reason why `passthru` exists is that it doesn't pass those attributes to the builder, so hash doesn't change. See https://github.com/NixOS/nix/pull/312
