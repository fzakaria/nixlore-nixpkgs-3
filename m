From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] optional config for teamviewer
Date: Thu, 30 Oct 2014 17:24:57 +0000
Message-ID: <4730.c61132438@nixpkgs.nixlore.dev>
In-Reply-To: <4730@nixpkgs.nixlore.dev>
References: <4730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4730#issuecomment-61132438
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lethalman the problem is that upstream url changes all the time.

@shdpl I would even add default url as it kills UX, but just assert config value is set and `throw` an error.
