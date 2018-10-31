From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pgloader was removed without replacement
Date: Wed, 31 Oct 2018 21:47:19 +0000
Message-ID: <49478.c434859413@nixpkgs.nixlore.dev>
In-Reply-To: <49478@nixpkgs.nixlore.dev>
References: <49478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49478#issuecomment-434859413
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`lispPackages` are relatively straightforward… `quicklispPackages` try to get scalability of grabbing packages from Quicklisp, and there is a nasty price, sure.

As an application-only package your expression is fine (it would be nice to have `meta` before inclusion in Nixpkgs).
