From: "anderspapitto" <anderspapitto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: i3status needs a default configuration file
Date: Mon, 16 Feb 2015 07:18:00 +0000
Message-ID: <5093.c74468204@nixpkgs.nixlore.dev>
In-Reply-To: <5093@nixpkgs.nixlore.dev>
References: <5093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5093#issuecomment-74468204
X-GitHub-Login: anderspapitto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just hit this as well. The file exists, however i3status should be looking in ${i3status}/etc/i3status.conf, rather than /etc/i3status.conf as it currently does.

```
[anders@gurney:~]$ find / -name i3status.conf 2>/dev/null
/nix/store/0kfsm0p69280xs16kzg2jz9671n0rilp-i3status-2.8/etc/i3status.conf
```
