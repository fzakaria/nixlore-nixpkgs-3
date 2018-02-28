From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deepin-icon-theme: init at 15.12.52
Date: Wed, 28 Feb 2018 21:40:11 +0000
Message-ID: <36142.c369392403@nixpkgs.nixlore.dev>
In-Reply-To: <36142@nixpkgs.nixlore.dev>
References: <36142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36142#issuecomment-369392403
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking for characters outside the ASCII range with the help of the program at https://github.com/NixOS/nixpkgs/pull/33801#issuecomment-357429520 and founding nothing:

```
$ pwd                                                                                                             
/tmp/deepin-icon-theme-15.12.52

$ find | ./checkfilenames                                                                                         
total: 0
```
