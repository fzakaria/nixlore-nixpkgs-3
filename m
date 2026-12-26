From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] melonloader-installer: 4.4.0 -> 4.4.1, modernize, dotnet 9 -> 10
Date: Sat, 26 Dec 2026 00:55:24 +0000
Message-ID: <607034.c8080663170@nixpkgs.nixlore.dev>
In-Reply-To: <607034@nixpkgs.nixlore.dev>
References: <607034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607034#issuecomment-8080663170
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`patches` is fine to use, but since this patch was so small I thought it'd be cleaner to have it inline as a `substituteInPlace`
