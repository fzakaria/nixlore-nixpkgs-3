From: "mogorman" <mogorman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: jekyll: linking to wrong version of python
Date: Fri, 08 Jan 2016 03:24:02 +0000
Message-ID: <12224.c169882165@nixpkgs.nixlore.dev>
In-Reply-To: <12224@nixpkgs.nixlore.dev>
References: <12224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12224#issuecomment-169882165
X-GitHub-Login: mogorman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i looked into it more and it looks like pygments.rb has a really screwy way to look for python pygments.  so even when i added it to the nix expression it didnt function
