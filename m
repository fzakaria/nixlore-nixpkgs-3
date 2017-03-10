From: "thomastjeffery" <thomastjeffery@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] meson: 0.35.0 -> 0.39.0
Date: Fri, 10 Mar 2017 21:52:27 +0000
Message-ID: <23725.c285794641@nixpkgs.nixlore.dev>
In-Reply-To: <23725@nixpkgs.nixlore.dev>
References: <23725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23725#issuecomment-285794641
X-GitHub-Login: thomastjeffery
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

True. Unfortunately that doesn't solve the problem either.

If you do want to update libhttpseverywhere, change

    minor = "3";

to

    minor = "10";

and the sha256 to

    sha256 = "235f5b7f96188d800470871774e31696fbde085b63f65bd71434af8e9e6ac8aa";
