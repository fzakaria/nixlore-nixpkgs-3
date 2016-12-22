From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell: workaround for bug with dynamic libraries on darwin
Date: Thu, 22 Dec 2016 09:38:13 +0000
Message-ID: <21351.c268758940@nixpkgs.nixlore.dev>
In-Reply-To: <21351@nixpkgs.nixlore.dev>
References: <21351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21351#issuecomment-268758940
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Great! I tested it locally for rocksdb, it's a bit of a hack but it should fix a whole bunch of packages until  this is fixed properly upstream.
