From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: find -perm /mode doesn't work on Darwin
Date: Sun, 30 Aug 2015 21:44:18 +0000
Message-ID: <9044.c136198072@nixpkgs.nixlore.dev>
In-Reply-To: <9044@nixpkgs.nixlore.dev>
References: <9044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9044#issuecomment-136198072
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

findutils is supposed to be part of the stdenv but for some reason it's not picked-up on OSX
