From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] FreeType 2.7.1 and Fontconfig defaults
Date: Mon, 27 Mar 2017 14:32:22 +0000
Message-ID: <23819.c289471813@nixpkgs.nixlore.dev>
In-Reply-To: <23819@nixpkgs.nixlore.dev>
References: <23819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23819#issuecomment-289471813
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem was actually in two places:

1) What @ttuegel mentioned -- `Source Code Pro` became a different font;
2) I had Full Hinting selected in XFCE settings D:

It seems much better now, thank you all!
