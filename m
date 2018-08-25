From: "ilyaigpetrov" <ilyaigpetrov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] (Installation media) Bootloader artwork refresh
Date: Sat, 25 Aug 2018 16:49:18 +0000
Message-ID: <33686.c415982097@nixpkgs.nixlore.dev>
In-Reply-To: <33686@nixpkgs.nixlore.dev>
References: <33686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33686#issuecomment-415982097
X-GitHub-Login: ilyaigpetrov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here is the flow for you, @samueldr :
`HiDPI, Quirks and Accessibility` →
```sh-session
error: no suitable video mode found.
Press any key to continue
```
→I press a key and select 720p
→the error above again appears, `Press any key...`, I press a key
→GRUB without HiDPI option, I select the default option→
```sh-session
error: no suitable video mode found.
Booting in blind mode
```
→The error doesn't go away.

P.S. The ISO image may be not of the last commit where you tried to apply arch wiki gotchats, but the previous.
