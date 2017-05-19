From: "pbogdan" <pbogdan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: services.offlineimap.path having no effect?
Date: Fri, 19 May 2017 15:23:31 +0000
Message-ID: <25922.c302732973@nixpkgs.nixlore.dev>
In-Reply-To: <25922@nixpkgs.nixlore.dev>
References: <25922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25922#issuecomment-302732973
X-GitHub-Login: pbogdan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

NVM, seems to be working with:

```
  services.offlineimap.path = [ pkgs.gnupg1compat ];
```
