From: "bakhtiyarneyman" <bakhtiyarneyman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't resume after hibernate
Date: Tue, 21 Jan 2020 00:35:42 +0000
Message-ID: <77584.c576471011@nixpkgs.nixlore.dev>
In-Reply-To: <77584@nixpkgs.nixlore.dev>
References: <77584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/77584#issuecomment-576471011
X-GitHub-Login: bakhtiyarneyman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding a swap device fixed the problem, thank you so much! 

There was a brief period where touchpad wouldn't work after resume, but that seems to automagically have gone away.
