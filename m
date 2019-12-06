From: "mtreca" <mtreca@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uw-ttyp0: init at 1.3
Date: Fri, 06 Dec 2019 17:41:14 +0000
Message-ID: <74864.c562669332@nixpkgs.nixlore.dev>
In-Reply-To: <74864@nixpkgs.nixlore.dev>
References: <74864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74864#issuecomment-562669332
X-GitHub-Login: mtreca
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, there is also the fonttosnft tool that the cherry font in nixpkgs uses. It's a simple matter of conversion but the results are not always.. accurate. Some fonts are cropped weirdly and the xft naming scheme is not as accurate as the xlfd one.
I will open a separate issue.
