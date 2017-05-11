From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elasticsearch service: remove postStart script
Date: Thu, 11 May 2017 10:55:33 +0000
Message-ID: <25701.c300755022@nixpkgs.nixlore.dev>
In-Reply-To: <25701@nixpkgs.nixlore.dev>
References: <25701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25701#issuecomment-300755022
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is pretty tricky, I think our tests expect the port to be up when the unit is Started. No?
