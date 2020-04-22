From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix khal
Date: Wed, 22 Apr 2020 21:08:41 +0000
Message-ID: <85811.c618041574@nixpkgs.nixlore.dev>
In-Reply-To: <85811@nixpkgs.nixlore.dev>
References: <85811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85811#issuecomment-618041574
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Works for me but I am getting weird warnings that I wasn't getting with the previously working version on master:
```
warning: In event c0a64b13-0ba5-41d6-99e3-069a75171076.ics, DTSTART has a timezone, but UNTIL does not. This might lead to errenous repeating instances (like missing the last intended instance or adding an extra one).
```
