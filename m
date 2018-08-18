From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] cmake: 3.11.2 -> 3.12.1
Date: Sat, 18 Aug 2018 17:09:34 +0000
Message-ID: <44910.c414072628@nixpkgs.nixlore.dev>
In-Reply-To: <44910@nixpkgs.nixlore.dev>
References: <44910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44910#issuecomment-414072628
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is cmake not using the provided libuv? It shouldn’t be building the vendored one.
