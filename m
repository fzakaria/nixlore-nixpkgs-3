From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] caja-dropbox: fix python dependency
Date: Wed, 05 Jun 2019 20:39:01 +0000
Message-ID: <62617.c499246261@nixpkgs.nixlore.dev>
In-Reply-To: <62617@nixpkgs.nixlore.dev>
References: <62617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62617#issuecomment-499246261
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can add `strictDeps = true` to the derivation to enable the distinction.
