From: "novoxd" <novoxd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dupeguru: init at 4.0.4
Date: Fri, 13 Dec 2019 15:07:27 +0000
Message-ID: <75054.c565474975@nixpkgs.nixlore.dev>
In-Reply-To: <75054@nixpkgs.nixlore.dev>
References: <75054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75054#issuecomment-565474975
X-GitHub-Login: novoxd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I recommend dropping `buildFlags` and `installFlags` and just using:
> 
> ```nix
>   makeFlags = [
>     "PREFIX=${placeholder ''out''}"
>     "NO_VENV=1"
>   ];
> ```

Nice! I did not even think about this.
