From: "pSub" <pSub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/51] Addition of a few new packages
Date: Sun, 10 Aug 2014 07:31:35 +0000
Message-ID: <3511.c51708446@nixpkgs.nixlore.dev>
In-Reply-To: <3511@nixpkgs.nixlore.dev>
References: <3511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3511#issuecomment-51708446
X-GitHub-Login: pSub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To make updating packages easier, your can split name and version in two attributes and refer to them in the url. Like `https://github.com/baskerville/${name}/archive/${version}.tar.gz`
