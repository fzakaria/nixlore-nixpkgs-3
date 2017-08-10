From: "lluchs" <lluchs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pcmanfm: build with gtk3
Date: Thu, 10 Aug 2017 19:40:39 +0000
Message-ID: <28048.c321652934@nixpkgs.nixlore.dev>
In-Reply-To: <28048@nixpkgs.nixlore.dev>
References: <28048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28048#issuecomment-321652934
X-GitHub-Login: lluchs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I changed the default on libfm back to gtk2 instead of gtk3. This way, it doesn't break any other gtk2 applications using the library.
