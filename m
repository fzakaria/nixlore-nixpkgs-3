From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Steam can't find 32-bit libraries
Date: Fri, 10 Nov 2017 20:10:57 +0000
Message-ID: <31384.c343573869@nixpkgs.nixlore.dev>
In-Reply-To: <31384@nixpkgs.nixlore.dev>
References: <31384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31384#issuecomment-343573869
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just use native Steam runtime. I'm not sure how well it works -- initially we moved _from_ it because we needed to override several libraries. However recently Steam made some changes which should help their Runtime to interact better with e.g. new Mesa drivers.
