From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.typing: 3.6.6 -> 3.7.4
Date: Thu, 15 Aug 2019 17:00:03 +0000
Message-ID: <66678.c521716545@nixpkgs.nixlore.dev>
In-Reply-To: <66678@nixpkgs.nixlore.dev>
References: <66678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66678#issuecomment-521716545
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

seeing as this triggers 500+ rebuilds, you may want to make this change against staging which is used to mitigate how much hydra has to rebuild.
