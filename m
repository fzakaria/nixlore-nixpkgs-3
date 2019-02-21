From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] excelCompare: init at 0.6.1
Date: Thu, 21 Feb 2019 18:50:25 +0000
Message-ID: <55434.c466119802@nixpkgs.nixlore.dev>
In-Reply-To: <55434@nixpkgs.nixlore.dev>
References: <55434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55434#issuecomment-466119802
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

you can write something like
```nix
{
meta.license = with stdenv.lib.licenses; [ mit asl20 ];
}
```
I have no idea whether it means OR or AND.
