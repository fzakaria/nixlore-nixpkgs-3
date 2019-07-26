From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spectral: v2019-03-03 -> v2019-08-15
Date: Fri, 26 Jul 2019 15:57:35 +0000
Message-ID: <65354.c515507770@nixpkgs.nixlore.dev>
In-Reply-To: <65354@nixpkgs.nixlore.dev>
References: <65354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65354#issuecomment-515507770
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you remove the wrapper and use `wrapQtAppsHook` instead? See for example https://github.com/NixOS/nixpkgs/pull/54525/commits/51d78034a1db78f8ce0ea3ba6fa20be590ed0ca2
