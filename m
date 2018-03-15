From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Samsung printer (splix) - NixOS [doesn't work with stock ppd] v/s Raspbian [works - generates good ppd]
Date: Thu, 15 Mar 2018 00:42:21 +0000
Message-ID: <36876.c373222242@nixpkgs.nixlore.dev>
In-Reply-To: <36876@nixpkgs.nixlore.dev>
References: <36876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36876#issuecomment-373222242
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@husnoo Can you find out what package on Raspbian provides the driver? Have you installed proprietary Samsung driver there? If not, can you try removing `samsungUnifiedLinuxDriver`? It seems we have latest version of `splix` but not the latest of the proprietary driver but you don't seem to use it.
