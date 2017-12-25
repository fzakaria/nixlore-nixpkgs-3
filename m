From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-generate-config: enable tp_smapi for old ThinkPads
Date: Mon, 25 Dec 2017 17:54:48 +0000
Message-ID: <33026.c353882668@nixpkgs.nixlore.dev>
In-Reply-To: <33026@nixpkgs.nixlore.dev>
References: <33026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33026#issuecomment-353882668
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I meant in general, not in the specific case, for example in #33033 I can't think of a reliable way to detect if the system is a laptop or not.

```
cat /sys/devices/virtual/dmi/id/chassis_type 
```

List of chassis type IDs: 
https://github.com/jhcloos/flashrom/blob/5ccc913c9d445b4c9e5611b2fa54bb73ea7c9676/dmi.c#L79

> Without going too off-topic, I have a X200 with libreboot on it, so tp_smapi does not work. Is there a way to detect this condition?

I envy you. Could you show me your `dmesg`?
