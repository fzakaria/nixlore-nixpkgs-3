From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Fontconfig warning: "/etc/fonts/fonts.conf": blank doesn't take any effect anymore
Date: Fri, 11 May 2018 19:06:39 +0000
Message-ID: <40219.c388457716@nixpkgs.nixlore.dev>
In-Reply-To: <40219@nixpkgs.nixlore.dev>
References: <40219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40219#issuecomment-388457716
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Which app were you running when this warning happened? According to @vcunat, ```/etc/fonts/2.11/fonts.conf``` should be found with the newer fontconfig. This could be a bug in how the app is using fontconfig.

See #24596.
