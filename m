From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openblas: disable static libs
Date: Thu, 02 Mar 2017 16:46:58 +0000
Message-ID: <22726.c283708646@nixpkgs.nixlore.dev>
In-Reply-To: <22726@nixpkgs.nixlore.dev>
References: <22726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22726#issuecomment-283708646
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can this go in? In case one needs static libraries they can override the derivation and modify the `makeFlags`.
