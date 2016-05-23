From: "h2horn" <h2horn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mosquitto service: init
Date: Mon, 23 May 2016 11:39:25 +0000
Message-ID: <15620.c220957044@nixpkgs.nixlore.dev>
In-Reply-To: <15620@nixpkgs.nixlore.dev>
References: <15620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15620#issuecomment-220957044
X-GitHub-Login: h2horn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I added a `hashedPassword` option, overriding the clear text `password` option if set.
