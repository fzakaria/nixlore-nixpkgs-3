From: "kloenk" <kloenk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS initrd secrets fallback support shouldn't run as part of a build
Date: Thu, 13 Aug 2020 17:33:03 +0000
Message-ID: <85000.c673610200@nixpkgs.nixlore.dev>
In-Reply-To: <85000@nixpkgs.nixlore.dev>
References: <85000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85000#issuecomment-673610200
X-GitHub-Login: kloenk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What about copying the secrets to /boot, not encrypted?
