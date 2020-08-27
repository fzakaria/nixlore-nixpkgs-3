From: "vincentbernat" <vincentbernat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bgpq4: init at 0.0.6
Date: Thu, 27 Aug 2020 18:32:34 +0000
Message-ID: <86072.c682119310@nixpkgs.nixlore.dev>
In-Reply-To: <86072@nixpkgs.nixlore.dev>
References: <86072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86072#issuecomment-682119310
X-GitHub-Login: vincentbernat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

 ❦ 27 août 2020 11:16 -07, Lassulus:

> +    rev = "${version}";
>
> ```suggestion
>     rev = version;
> ```

Thanks. Dunno why I didn't do that!
