From: "yuyuyureka" <yuyuyureka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yarn-berry-fetcher: fix build with clang 23
Date: Tue, 15 Dec 2026 17:25:16 +0000
Message-ID: <602738.c7743683585@nixpkgs.nixlore.dev>
In-Reply-To: <602738@nixpkgs.nixlore.dev>
References: <602738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602738#issuecomment-7743683585
X-GitHub-Login: yuyuyureka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

axfive-libzip 0.2.6 has the new bindgen dep.
So the next release of yarn-berry-fetcher will get rid of this hack.
