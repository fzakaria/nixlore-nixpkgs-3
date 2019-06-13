From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] winePackages.fonts: init at 4.0
Date: Thu, 13 Jun 2019 16:39:08 +0000
Message-ID: <63044.c501781003@nixpkgs.nixlore.dev>
In-Reply-To: <63044@nixpkgs.nixlore.dev>
References: <63044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63044#issuecomment-501781003
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it is possible to have a `fonts` output. If the normal build does build `.FON` fonts, then it seems to make sense to just install everything into an extra output.
