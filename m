From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd-networkd: link: Name -> OriginalName
Date: Fri, 16 Aug 2019 02:48:30 +0000
Message-ID: <66703.c521865138@nixpkgs.nixlore.dev>
In-Reply-To: <66703@nixpkgs.nixlore.dev>
References: <66703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66703#issuecomment-521865138
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not an expert either but I don't see `Name` on `man systemd.link` [1] and

```
Aug 15 22:05:28 systemd-udevd[916]: /etc/systemd/network/default.link: No valid settings found in the [Match] section. The file will match all interfaces. If that is intended, please add OriginalName=* in the [Match] section.
Aug 15 22:05:28 systemd-udevd[916]: /etc/systemd/network/default.link:2: Unknown lvalue 'Name' in section 'Match', ignoring
```

[1] https://manpages.debian.org/buster/udev/systemd.link.5.en.html#[MATCH]_SECTION_OPTIONS
