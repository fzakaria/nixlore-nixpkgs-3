From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: srtp crashes chromium 46.0.2490.71 (latest unstable)
Date: Mon, 16 Nov 2015 13:35:41 +0000
Message-ID: <10555.c157028170@nixpkgs.nixlore.dev>
In-Reply-To: <10555@nixpkgs.nixlore.dev>
References: <10555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10555#issuecomment-157028170
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OpenSSL was more or less officially supported at the time I created the Chromium source build but it was broken by upstream on a regular basis, so I switched to NSS. It however seems to have changed, see the the following document: https://docs.google.com/document/d/1ML11ZyyMpnAr6clIAwWrXD53pQgNR-DppMYwt9XvE6s/view
I'm working on Chromium this week, so I'll investigate and test this as well.
