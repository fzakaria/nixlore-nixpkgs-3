From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: can't owerride wrapper
Date: Fri, 27 May 2016 10:31:27 +0000
Message-ID: <15743.c222114318@nixpkgs.nixlore.dev>
In-Reply-To: <15743@nixpkgs.nixlore.dev>
References: <15743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15743#issuecomment-222114318
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nice! When those patches are in channel or if you move to patched nixpkgs you can simplify this greatly (just use stock `rxvt_unicode-with-plugins` with an override).
