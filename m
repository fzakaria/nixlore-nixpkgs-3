From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mariadb produces .pc file with borked includedir=
Date: Tue, 20 Feb 2018 07:24:53 +0000
Message-ID: <35143.c366888278@nixpkgs.nixlore.dev>
In-Reply-To: <35143@nixpkgs.nixlore.dev>
References: <35143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35143#issuecomment-366888278
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I started a build last night with this patch: https://github.com/bjornfor/nixpkgs/commit/d5299daa9f496fb5f4e41ece6d14d3c467cdcfd8.

I think both patches fixes the .pc file.
