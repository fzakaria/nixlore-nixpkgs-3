From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot add printer with GNOME GUI (grayed out)
Date: Sat, 02 Jan 2016 16:32:01 +0000
Message-ID: <12058.c168404739@nixpkgs.nixlore.dev>
In-Reply-To: <12058@nixpkgs.nixlore.dev>
References: <12058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12058#issuecomment-168404739
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, scp-dbus-service is in system_config_printer (s-c-p, doh!):

```
/nix/store/8p4w7v88winr0zlgqd08qnc4hh8picia-system-config-printer-1.3.12/bin/scp-dbus-service
```

If only upstream application developer respected the configure time --prefix flag... grrr..
