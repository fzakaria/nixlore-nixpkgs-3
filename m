From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Lightdm does not "remember" user session
Date: Tue, 22 Mar 2016 15:07:35 +0000
Message-ID: <10349.c199857381@nixpkgs.nixlore.dev>
In-Reply-To: <10349@nixpkgs.nixlore.dev>
References: <10349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10349#issuecomment-199857381
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Where would `lightdm` save user preferences? There is no file or directory with `lightdm` in its name on `$HOME`:

```
$ find $HOME -iname "*lightdm*" -or -iname ".*lightdm*"
```

No file is found.

On Gentoo Linux also there is no such file.
