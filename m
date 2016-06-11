From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Update node packages
Date: Sat, 11 Jun 2016 10:13:37 +0000
Message-ID: <16137.c225349878@nixpkgs.nixlore.dev>
In-Reply-To: <16137@nixpkgs.nixlore.dev>
References: <16137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16137#issuecomment-225349878
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I cannot reproduce current Travis failure -- it seems that it's because something is mounted `noexec` (`/tmp`?). cc @domenkozar -- I remember you did some Travis-related changes lately.
