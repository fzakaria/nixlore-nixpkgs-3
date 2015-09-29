From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] heyefi service: move service definition from networking to misc
Date: Tue, 29 Sep 2015 02:11:56 +0000
Message-ID: <10118.c143924396@nixpkgs.nixlore.dev>
In-Reply-To: <10118@nixpkgs.nixlore.dev>
References: <10118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10118#issuecomment-143924396
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jagajaga I should have wrote that in the description, sorry.

I thought maybe I had miscategorized my service, because I see the networking directory has low-level networking stuff like bind and dhcpd, but after looking more carefully at what is in that directory, I think it is categorized okay (it is a service that makes a webserver available on a particular port, so that seems like networking!), so I will close this PR.
