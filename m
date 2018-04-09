From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packaging up libpostal
Date: Mon, 09 Apr 2018 08:53:56 +0000
Message-ID: <38024.c379681795@nixpkgs.nixlore.dev>
In-Reply-To: <38024@nixpkgs.nixlore.dev>
References: <38024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38024#issuecomment-379681795
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

At what moment is data location fixed? I guess if a user can use `libpostal_data` to download data to some place and tell `libpostal` to use this place, then the tool can stay.

No idea about `pkgconfig` being neccessary or not; but if there are no problems without it, then indeed it is not needed as an input.
