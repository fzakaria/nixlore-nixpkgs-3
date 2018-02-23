From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS system misconfiguration: ldconfig -p has exit status 1
Date: Fri, 23 Feb 2018 16:43:06 +0000
Message-ID: <35387.c368064599@nixpkgs.nixlore.dev>
In-Reply-To: <35387@nixpkgs.nixlore.dev>
References: <35387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35387#issuecomment-368064599
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What is this call usually used for? To enumerate library directories? If so we could emulate it in our `stdenv` just for builds (though I'm not sure we want this instead of patching packages and telling upstream to fix their stuff).
