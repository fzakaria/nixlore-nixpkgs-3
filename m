From: "pvgoran" <pvgoran@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/tomcat: allow verbatim config override
Date: Thu, 02 Aug 2018 08:50:53 +0000
Message-ID: <35443.c409854837@nixpkgs.nixlore.dev>
In-Reply-To: <35443@nixpkgs.nixlore.dev>
References: <35443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35443#issuecomment-409854837
X-GitHub-Login: pvgoran
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mic92 @polynomial What's the deal with the type of `virtualHosts` in this PR? Why is its `name` attribute `types.listOf types.str` and not just `types.str`? And its `webapps` attribute is not described at all!
