From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nginx: make enabling SSL port-specific
Date: Wed, 26 Jul 2017 15:35:24 +0000
Message-ID: <27426.c318091416@nixpkgs.nixlore.dev>
In-Reply-To: <27426@nixpkgs.nixlore.dev>
References: <27426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27426#issuecomment-318091416
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently `.enableSSL = true;` doesn't do anything besides triggering the warning. Is it ok?
