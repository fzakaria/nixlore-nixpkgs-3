From: "mdedetrich" <mdedetrich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: X won't start with Nvidia or Nouveau drivers on GTX 860M
Date: Thu, 28 Nov 2019 09:48:59 +0000
Message-ID: <7696.c559421544@nixpkgs.nixlore.dev>
In-Reply-To: <7696@nixpkgs.nixlore.dev>
References: <7696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7696#issuecomment-559421544
X-GitHub-Login: mdedetrich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah I had the same issue on my Thinkpad P1 Gen 2 laptop, I had to add `"intel"` to my `videoDrivers` section, the wiki has also been updated.
