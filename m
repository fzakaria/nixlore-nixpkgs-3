From: "pvgoran" <pvgoran@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mysql: support package=mysql57
Date: Mon, 19 Nov 2018 15:43:52 +0000
Message-ID: <49735.c439937763@nixpkgs.nixlore.dev>
In-Reply-To: <49735@nixpkgs.nixlore.dev>
References: <49735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49735#issuecomment-439937763
X-GitHub-Login: pvgoran
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks! Does this mean that any local user will be able to log in as the root db user without a password then?

Yes. This is how the default configuration (with `mariadb`) works.
