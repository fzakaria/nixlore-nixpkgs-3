From: "uvNikita" <uvNikita@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gitea: fix pre start script
Date: Thu, 23 Aug 2018 08:00:31 +0000
Message-ID: <44979.c415327606@nixpkgs.nixlore.dev>
In-Reply-To: <44979@nixpkgs.nixlore.dev>
References: <44979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44979#issuecomment-415327606
X-GitHub-Login: uvNikita
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure if it's relevant to this PR, but I'm running gitea on nixos 18.03 and currently, it's failing to start with this error message:
```
panic: fail to set message file(uk-UA): open conf/locale/locale_uk-UA.ini: no such file or directory
```
