From: "deepfire" <deepfire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: arduino: No GSettings schemas are installed on the system
Date: Thu, 13 Apr 2017 17:17:27 +0000
Message-ID: <21647.c293965154@nixpkgs.nixlore.dev>
In-Reply-To: <21647@nixpkgs.nixlore.dev>
References: <21647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21647#issuecomment-293965154
X-GitHub-Login: deepfire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I get the same issue with `system-config-printer`, when I click a button to provide the `.ppd` file for a new printer:
```
(system-config-printer.py:1472): GLib-GIO-ERROR **: No GSettings schemas are installed on the system
Trace/breakpoint trap
```

`nixpkgs` is `master`, as of April 13th (`26a4f891e646d281c1c51f5be05c10f0cdd6ec24`)
