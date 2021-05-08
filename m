From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Request: tmpOnTmpfs size option
Date: Sat, 08 May 2021 21:13:15 +0000
Message-ID: <23912.c835516468@nixpkgs.nixlore.dev>
In-Reply-To: <23912@nixpkgs.nixlore.dev>
References: <23912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23912#issuecomment-835516468
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@pinpox  have you tried increasing size of /tmp ?
eg 

```
services.logind.extraConfig = ''
    RuntimeDirectorySize=20G
  '';
```
