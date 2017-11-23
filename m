From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Assumed value of MB_LEN_MAX wrong with clang
Date: Thu, 23 Nov 2017 11:58:15 +0000
Message-ID: <26334.c346599705@nixpkgs.nixlore.dev>
In-Reply-To: <26334@nixpkgs.nixlore.dev>
References: <26334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26334#issuecomment-346599705
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can not reproduce this. Could you post the output of `clang -dD -E foo.c`?
