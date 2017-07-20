From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] exhibitor: init at 3.4.9
Date: Thu, 20 Jul 2017 13:14:51 +0000
Message-ID: <27508.c316699222@nixpkgs.nixlore.dev>
In-Reply-To: <27508@nixpkgs.nixlore.dev>
References: <27508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27508#issuecomment-316699222
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@volth oh, I might be wrong! When I use Ivy (even to resolve Maven dependencies), I can specify dependency ranges (e.g., give me something from the 1.3.x release) and I assumed Maven would allow something similar but it looks like they explicitly decided against that based on [this answer](https://stackoverflow.com/a/1172371). If that's the case, then you're probably right about it being deterministic.

@shlevy what are we missing? 😄
