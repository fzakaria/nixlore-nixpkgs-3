From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: add option for silent boot
Date: Mon, 11 Dec 2017 05:35:27 +0000
Message-ID: <32555.c350626785@nixpkgs.nixlore.dev>
In-Reply-To: <32555@nixpkgs.nixlore.dev>
References: <32555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32555#issuecomment-350626785
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ubuntu uses **Plymouth**.

It can get enabled in NixOS but looks broken (that is another issue).

```
  boot.plymouth.enable = true;
```

Should we enable it by default for any `displayManager`?
