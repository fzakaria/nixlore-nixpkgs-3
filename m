From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] heroku: 3.43.2 -> 3.43.12 and wrap the downloaded binary
Date: Fri, 04 Nov 2016 07:56:21 +0000
Message-ID: <18532.c258365275@nixpkgs.nixlore.dev>
In-Reply-To: <18532@nixpkgs.nixlore.dev>
References: <18532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18532#issuecomment-258365275
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mic92, we now wrap the heroku binary using `buildFHSUserEnv` so things are actually working without workarounds.
