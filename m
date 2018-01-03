From: "michaelpj" <michaelpj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: arbtt doesn't build on unstable
Date: Wed, 03 Jan 2018 11:05:12 +0000
Message-ID: <33363.c354986735@nixpkgs.nixlore.dev>
In-Reply-To: <33363@nixpkgs.nixlore.dev>
References: <33363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33363#issuecomment-354986735
X-GitHub-Login: michaelpj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ran into this yesterday. The issues is with the `bytestring-progress` dep. I raised https://github.com/acw/bytestring-progress/issues/7 and the author has fixed it, so hopefully this will sort itself out with the next hackage update.
