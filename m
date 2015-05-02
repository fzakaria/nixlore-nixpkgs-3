From: "catalin-hritcu" <catalin-hritcu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Powertop doesn't work out of the box
Date: Sat, 02 May 2015 12:34:48 +0000
Message-ID: <5424.c98353632@nixpkgs.nixlore.dev>
In-Reply-To: <5424@nixpkgs.nixlore.dev>
References: <5424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5424#issuecomment-98353632
X-GitHub-Login: catalin-hritcu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same problem as in the original post on a Thinkpad 440p running Arch Linux. Output looks a bit strange too:

```
  unknown op '{'
                Model-specific registers (MSR)           not found (try enabling CONFIG_X86_MSR).
                                                                                                         read_msr cpu0 0xe8 : No such file or directory
```
