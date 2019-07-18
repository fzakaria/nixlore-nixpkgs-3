From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesa: build iris
Date: Thu, 18 Jul 2019 18:25:24 +0000
Message-ID: <65017.c512932081@nixpkgs.nixlore.dev>
In-Reply-To: <65017@nixpkgs.nixlore.dev>
References: <65017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65017#issuecomment-512932081
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it's perfectly sensible to be able to build iris, __and__ defer to what upstream has as defaults.

> The alternative is that you can build these drivers yourself and add them to opengl extraPackages:

Iris is highly desirous atm so I wouldn't want users to just have to do that.
