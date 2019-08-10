From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix letsencrypt
Date: Sat, 10 Aug 2019 12:27:13 +0000
Message-ID: <60219.c520145072@nixpkgs.nixlore.dev>
In-Reply-To: <60219@nixpkgs.nixlore.dev>
References: <60219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60219#issuecomment-520145072
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, there was some wrong escaping of `${cert}`, and a missing `</para>`, which caused the manual build to fail. Should be good now :-)
