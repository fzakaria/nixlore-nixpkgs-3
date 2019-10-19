From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] awesome: Make sure it compiles with luajit
Date: Sat, 19 Oct 2019 14:30:16 +0000
Message-ID: <71292.c544151964@nixpkgs.nixlore.dev>
In-Reply-To: <71292@nixpkgs.nixlore.dev>
References: <71292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71292#issuecomment-544151964
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This will certainly enable removing the duplication but it will require changes to the Nixpkgs' module and home-manager's module similarly. Taking this into consideration, I think it'll be wiser to tackle this proposal in a separate PR. I don't use home-manager but I think my change won't break the way home-manager adds Lua modules to the search path.
