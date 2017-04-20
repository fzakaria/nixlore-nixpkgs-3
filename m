From: "pbogdan" <pbogdan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOps deploy build fails when using +1000 keys - bash argument list too long
Date: Thu, 20 Apr 2017 20:06:28 +0000
Message-ID: <25057.c295885605@nixpkgs.nixlore.dev>
In-Reply-To: <25057@nixpkgs.nixlore.dev>
References: <25057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25057#issuecomment-295885605
X-GitHub-Login: pbogdan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apologies for butting in as I know next to nothing about nixops but could you confirm how many keys are you using? I'm on 17.03 as well and tried to reproduce with 10000 keys (`phpmyadmin1` - `phpmyadmin10000`)  and, while very slow, `nixops deploy -dtest --build-only` has been happily chugging along for the last 40 minutes whereas it seems to abort immediately for you.
