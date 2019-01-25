From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nextcloud-client: fix qt error at startup
Date: Fri, 25 Jan 2019 14:56:31 +0000
Message-ID: <54484.c457598615@nixpkgs.nixlore.dev>
In-Reply-To: <54484@nixpkgs.nixlore.dev>
References: <54484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54484#issuecomment-457598615
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Setting `QT_PLUGIN_PATH` seems to be a quite common workaround.

I guess it doesn't make sense to stall this PR further on the decision between #44047 and #54525.
