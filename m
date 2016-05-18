From: "garbas" <garbas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gcc-5.3.0-lib contains 32 bit libs in lib64 and breaks buildFHSUserEnv/buildFHSChrootEnv
Date: Wed, 18 May 2016 15:45:07 +0000
Message-ID: <15033.c220068991@nixpkgs.nixlore.dev>
In-Reply-To: <15033@nixpkgs.nixlore.dev>
References: <15033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15033#issuecomment-220068991
X-GitHub-Login: garbas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@abbradar thx! for finding duplicate

i experienced the same issue at #15533. is it possible that this is caused by "recent" multiple outputs merge?
