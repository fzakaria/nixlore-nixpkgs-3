From: "bene1618" <bene1618@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] Add background option to dhcpcd
Date: Thu, 05 Sep 2019 10:09:28 +0000
Message-ID: <58526.c528295913@nixpkgs.nixlore.dev>
In-Reply-To: <58526@nixpkgs.nixlore.dev>
References: <58526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58526#issuecomment-528295913
X-GitHub-Login: bene1618
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried to implement @gloaming 's suggestion. I do not really understand if the standard behaviour (without any of the options) differs from "waitip", so I left out the "if-network-up" option.
