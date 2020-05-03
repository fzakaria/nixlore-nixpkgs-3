From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Cmake paths patch 1/? (boost, aws-sdk-cpp)
Date: Sun, 03 May 2020 15:56:00 +0000
Message-ID: <85254.c623131082@nixpkgs.nixlore.dev>
In-Reply-To: <85254@nixpkgs.nixlore.dev>
References: <85254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85254#issuecomment-623131082
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just wanted to say that both this and https://github.com/NixOS/nixpkgs/pull/73940 _work_, as mentioned in #85922 . What I've found out today though, was that with the workaround supplied at: https://github.com/NixOS/nixpkgs/pull/85922#issuecomment-619075044

Makes (e.g) `mtxclient` reference `boost.dev`. With either this or the other patch, it doesn't.
