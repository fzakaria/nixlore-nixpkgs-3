From: "mogorman" <mogorman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gpgCard support for encrypted drives does not seem to work
Date: Fri, 11 Oct 2019 02:27:06 +0000
Message-ID: <70919.c540872712@nixpkgs.nixlore.dev>
In-Reply-To: <70919@nixpkgs.nixlore.dev>
References: <70919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/70919#issuecomment-540872712
X-GitHub-Login: mogorman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was able to solve it by doing ${pathtofile} I think it would help if more examples explained this. but not really a bug.
