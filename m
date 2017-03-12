From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nodePackages.'@captainsafia/legit': init at 2.0.1
Date: Sun, 12 Mar 2017 16:14:16 +0000
Message-ID: <23509.c285955030@nixpkgs.nixlore.dev>
In-Reply-To: <23509@nixpkgs.nixlore.dev>
References: <23509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23509#issuecomment-285955030
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ legit list
```

is empty, because `/nix/store/87dv738w4kdwc5648vlwz924lskqyyz3-node-_at_captainsafia_slash_legit-2.0.1/lib/node_modules/@captainsafia/legit/licenses` is empty too. Should there be license files present in the module?
