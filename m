From: "boj" <boj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Upgrade to 18.03 results in herbsluftwm window nav resetting keyboard layout
Date: Fri, 06 Apr 2018 07:35:39 +0000
Message-ID: <38458.c379173192@nixpkgs.nixlore.dev>
In-Reply-To: <38458@nixpkgs.nixlore.dev>
References: <38458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38458#issuecomment-379173192
X-GitHub-Login: boj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems I had an errant `.Xmodmap` with jp settings confusing things.
