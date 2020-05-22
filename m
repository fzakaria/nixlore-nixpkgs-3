From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Herbstluftwm: 0.8.1 -> 0.8.2 + add test
Date: Fri, 22 May 2020 19:11:01 +0000
Message-ID: <87003.c632865591@nixpkgs.nixlore.dev>
In-Reply-To: <87003@nixpkgs.nixlore.dev>
References: <87003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87003#issuecomment-632865591
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

running the test gives me this:
```
ensure we can open a new terminal
machine: sending monitor command: sendkey alt-ret
machine # [   65.547303] nscd[824]: 824 checking for monitored file `/etc/netgroup': No such file or directory
machine: Waiting for a window to appear
machine: must succeed: xwininfo -root -tree | sed 's/.*0x[0-9a-f]* \"\([^\"]*\)\".*/\1/; t; d'
(0.15 seconds)
machine: must succeed: xwininfo -root -tree | sed 's/.*0x[0-9a-f]* \"\([^\"]*\)\".*/\1/; t; d'
(0.11 seconds)
machine: must succeed: xwininfo -root -tree | sed 's/.*0x[0-9a-f]* \"\([^\"]*\)\".*/\1/; t; d'
(0.16 seconds)
machine: must succeed: xwininfo -root -tree | sed 's/.*0x[0-9a-f]* \"\([^\"]*\)\".*/\1/; t; d'
(0.13 seconds)
machine: must succeed: xwininfo -root -tree | sed 's/.*0x[0-9a-f]* \"\([^\"]*\)\".*/\1/; t; d'
(0.10 seconds)
machine # [   71.112872] xsession[1072]: /nix/store/by1dhhi4jrk3iva3rgrf007254m1lfbp-herbstluftwm-0.8.2/etc/xdg/herbstluftwm/autostart: line 168: /etc/xdg/herbstluftwm/panel.sh: No such file or directory
machine: must succeed: xwininfo -root -tree | sed 's/.*0x[0-9a-f]* \"\([^\"]*\)\".*/\1/; t; d'
(0.06 seconds)
```
