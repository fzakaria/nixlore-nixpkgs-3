From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] phpfpm: add options
Date: Mon, 01 Jul 2019 11:52:54 +0000
Message-ID: <63962.c507232945@nixpkgs.nixlore.dev>
In-Reply-To: <63962@nixpkgs.nixlore.dev>
References: <63962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63962#issuecomment-507232945
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, I missed the moment with the global php.ini configuration.
It is possible that someone else is using tcp connection with option c `listen = "127.0.0.1:9000";` In this case, it remains possible to use tcp connection.
