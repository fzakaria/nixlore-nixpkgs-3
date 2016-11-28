From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] idea-ultimate: 2016.2.2 -> 2016.2.5
Date: Mon, 28 Nov 2016 23:05:26 +0000
Message-ID: <20771.c263423560@nixpkgs.nixlore.dev>
In-Reply-To: <20771@nixpkgs.nixlore.dev>
References: <20771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20771#issuecomment-263423560
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, you need to update the sha for the file:

```
trying https://download.jetbrains.com/idea/ideaIU-2016.2.5.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100   154  100   154    0     0   1394      0 --:--:-- --:--:-- --:--:--  1439
100  486M  100  486M    0     0   104M      0  0:00:04  0:00:04 --:--:--  111M
output path ‘/nix/store/v9xin0v60qsxvb45r3n89iz93qg7342z-ideaIU-2016.2.5.tar.gz’ has sha256 hash ‘0g8v3fw3610gyi25x489vlb72200rgb3b4rwh0igr4w35gwdv91h’ when ‘1z5kr47n3hhx0ck163193lwlh76sykgchnq9hw1ihi25n6655j1z’ was expected
```
