From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: latexindent broken due to missing perl modules
Date: Fri, 03 May 2019 14:37:17 +0000
Message-ID: <35537.c489117771@nixpkgs.nixlore.dev>
In-Reply-To: <35537@nixpkgs.nixlore.dev>
References: <35537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35537#issuecomment-489117771
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed in b6d0bdf5136031b49d174e638e7d0bdc8c5e5a12
Unfortunately we run into a darwin issue with `buildPerlModule` #35353
