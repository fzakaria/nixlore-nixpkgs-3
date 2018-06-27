From: "kliu128" <kliu128@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] firebird-emu: init at 1.4
Date: Wed, 27 Jun 2018 21:07:01 +0000
Message-ID: <42663.c400829225@nixpkgs.nixlore.dev>
In-Reply-To: <42663@nixpkgs.nixlore.dev>
References: <42663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42663#issuecomment-400829225
X-GitHub-Login: kliu128
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
ld: warning: ignoring file moc_emuthread.o, file was built for unsupported file format ( 0xDE 0xC0 0x17 0x0B 0x00 0x00 0x00 0x00 0x14 0x00 0x00 0x00 0xBC 0x95 0x06 0x00 ) which is not the architecture being linked (x86_64): moc_emuthread.o
...
```

Weird, is it not building for the correct architecture on Darwin? Anyway, not sure I can debug this without Mac hardware, so should I just set platforms to `linux` for the time being?
