From: "trobert" <trobert@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] openconnect: add support for pkcs11 smartcards
Date: Tue, 05 Nov 2019 10:17:28 +0000
Message-ID: <68780.c549758330@nixpkgs.nixlore.dev>
In-Reply-To: <68780@nixpkgs.nixlore.dev>
References: <68780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68780#issuecomment-549758330
X-GitHub-Login: trobert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think nobody links against libopenconnect anyway(only the binay is used).
so I'll move everything to buildInputs.
