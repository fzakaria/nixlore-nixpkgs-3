From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gettext: apply patch for CVE 2018-18751
Date: Fri, 05 Apr 2019 09:35:38 +0000
Message-ID: <58997.c480212342@nixpkgs.nixlore.dev>
In-Reply-To: <58997@nixpkgs.nixlore.dev>
References: <58997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58997#issuecomment-480212342
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On 18.09 it is also failing and yes I still believe that it is being built twice due to bootstrapping. Darwin bootstrapping may still be different.

@GrahamcOfBorg build gettext
