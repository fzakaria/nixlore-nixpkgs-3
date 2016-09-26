From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Slow boot after "openssl: 1.0.1t -> 1.0.1u, 1.0.2h -> 1.0.2i, 1.1.0 -> 1.1.0a"
Date: Mon, 26 Sep 2016 10:31:53 +0000
Message-ID: <18939.c249535126@nixpkgs.nixlore.dev>
In-Reply-To: <18939@nixpkgs.nixlore.dev>
References: <18939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18939#issuecomment-249535126
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Idea: do your old generations include our hardening changes? Maybe GRUB gets build with some incompatible flag...

EDIT: nevermind, GRUB doesn't change in your experiment as you describe it, just kernel and ramdisks -- hence, GRUB is not guilty AFAICS.
