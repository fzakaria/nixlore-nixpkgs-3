From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bulidkite agent does not work anymore
Date: Sun, 29 Mar 2020 13:41:11 +0000
Message-ID: <82042.c605637493@nixpkgs.nixlore.dev>
In-Reply-To: <82042@nixpkgs.nixlore.dev>
References: <82042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/82042#issuecomment-605637493
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We should still update go to 1.14.1, which includes a less invasive migitation attempt - it might be people might not be able to easily update kernels. This bump should also be backported to 20.03.
