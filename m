From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ati_unfree: don't build with kernel 4.14
Date: Sun, 10 May 2020 23:53:43 +0000
Message-ID: <36802.c626409181@nixpkgs.nixlore.dev>
In-Reply-To: <36802@nixpkgs.nixlore.dev>
References: <36802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36802#issuecomment-626409181
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem is still reproducible with 20.03 and Kernel 4.4.x, 4.9.x, 4.14.x, 5.4.39 and 5.6.11.

The next steps here would be to check out the patches in https://github.com/NixOS/nixpkgs/issues/36802#issuecomment-574942097 and create a PR from it. (i currently work on other things)
