From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boost170: Fix cmake files
Date: Sun, 03 May 2020 15:55:58 +0000
Message-ID: <73940.c623131080@nixpkgs.nixlore.dev>
In-Reply-To: <73940@nixpkgs.nixlore.dev>
References: <73940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73940#issuecomment-623131080
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just wanted to say that both this and https://github.com/NixOS/nixpkgs/pull/85254 _work_, as mentioned in #85922 . What I've found out today though, was that with the workaround supplied at: https://github.com/NixOS/nixpkgs/pull/85922#issuecomment-619075044

Makes (e.g) `mtxclient` reference `boost.dev`. With either this or the other patch, it doesn't.
