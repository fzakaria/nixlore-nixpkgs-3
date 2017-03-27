From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] FreeType 2.7.1 and Fontconfig defaults
Date: Mon, 27 Mar 2017 13:11:06 +0000
Message-ID: <23819.c289448663@nixpkgs.nixlore.dev>
In-Reply-To: <23819@nixpkgs.nixlore.dev>
References: <23819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23819#issuecomment-289448663
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My rendered fonts has become thinner and... worse (subjectively). I'll try to find out differences later but maybe you have any immediate ideas? The fonts themselves has not changed, so this probably is something about hinting/antialiasing. I use default fontconfig settings sans DPI, difference is most visible with Source Code Pro (in Emacs).
