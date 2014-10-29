From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] A language security tool called Hammer is added
Date: Wed, 29 Oct 2014 08:00:39 +0000
Message-ID: <4714.c60885883@nixpkgs.nixlore.dev>
In-Reply-To: <4714@nixpkgs.nixlore.dev>
References: <4714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4714#issuecomment-60885883
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Easier route is to change `version = "e7aa734";`

If you're going to apply a patch, make sure you copy it into nixpkgs `hammer` directory. Grep around for `patches =`
