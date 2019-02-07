From: "noonien" <noonien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetchurl failing if chosen mirror fails
Date: Thu, 07 Feb 2019 18:29:56 +0000
Message-ID: <55395.c461543228@nixpkgs.nixlore.dev>
In-Reply-To: <55395@nixpkgs.nixlore.dev>
References: <55395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55395#issuecomment-461543228
X-GitHub-Login: noonien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It appears I was mistaken, the first mirror seems to be tried first, which fails, then the second, and only one left, fails as well.

The actual bug is #55274, solved by #55269.
