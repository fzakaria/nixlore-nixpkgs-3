From: "makefu" <makefu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] exfat-nofuse: backport unbreak for 4.18 and 4.20
Date: Fri, 18 Jan 2019 07:18:12 +0000
Message-ID: <54228.c455450157@nixpkgs.nixlore.dev>
In-Reply-To: <54228@nixpkgs.nixlore.dev>
References: <54228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54228#issuecomment-455450157
X-GitHub-Login: makefu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`mount -t exfat` should use the non-fuse module (check dmesg) :+1:
