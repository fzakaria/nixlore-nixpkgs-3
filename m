From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildFHSUserEnv segment fault [easy connect]
Date: Sat, 09 May 2020 12:58:56 +0000
Message-ID: <83208.c626172470@nixpkgs.nixlore.dev>
In-Reply-To: <83208@nixpkgs.nixlore.dev>
References: <83208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/83208#issuecomment-626172470
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `runScript = ''${easyConnectFiles}/usr/share/sangfor/EasyConnect/EasyConnect ''`

Why not:

```nix
runScript = "${easyConnectFiles}/usr/share/sangfor/EasyConnect/EasyConnect"
```

?
