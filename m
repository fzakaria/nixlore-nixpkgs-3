From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Docker network / socket issues
Date: Fri, 11 Dec 2015 18:38:32 +0000
Message-ID: <11478.c164013281@nixpkgs.nixlore.dev>
In-Reply-To: <11478@nixpkgs.nixlore.dev>
References: <11478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11478#issuecomment-164013281
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jgillich you mean `socketActivation = true`? That helped me.
