From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: "systemctl list-unit-files" doesn't work
Date: Mon, 01 Feb 2016 12:44:59 +0000
Message-ID: <1083.c177956361@nixpkgs.nixlore.dev>
In-Reply-To: <1083@nixpkgs.nixlore.dev>
References: <1083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1083#issuecomment-177956361
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's still not fixed (if I guess correctly that what I see is the same bug):

```
> systemctl is-enabled tlp
Failed to get unit file state for tlp.service: Too many levels of symbolic links
```
