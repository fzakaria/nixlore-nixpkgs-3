From: "moaxcp" <moaxcp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot update system
Date: Tue, 25 Sep 2018 01:22:54 +0000
Message-ID: <47199.c424176286@nixpkgs.nixlore.dev>
In-Reply-To: <47199@nixpkgs.nixlore.dev>
References: <47199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47199#issuecomment-424176286
X-GitHub-Login: moaxcp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
[106070.823977] ata3.00: exception Emask 0x0 SAct 0x2 SErr 0x0 action 0x0
[106070.823989] ata3.00: irq_stat 0x40000008
[106070.823997] ata3.00: failed command: READ FPDMA QUEUED
[106070.824015] ata3.00: cmd 60/08:08:58:bb:55/00:00:1a:00:00/40 tag 1 ncq dma 4096 in
                         res 41/40:00:58:bb:55/00:00:1a:00:00/40 Emask 0x409 (media error) <F>
[106070.824023] ata3.00: status: { DRDY ERR }
[106070.824029] ata3.00: error: { UNC }
[106070.825055] ata3.00: configured for UDMA/100
[106070.825087] sd 2:0:0:0: [sdb] tag#1 FAILED Result: hostbyte=DID_OK driverbyte=DRIVER_SENSE
[106070.825094] sd 2:0:0:0: [sdb] tag#1 Sense Key : Medium Error [current]
[106070.825100] sd 2:0:0:0: [sdb] tag#1 Add. Sense: Unrecovered read error - auto reallocate failed
[106070.825107] sd 2:0:0:0: [sdb] tag#1 CDB: Read(10) 28 00 1a 55 bb 58 00 00 08 00
[106070.825111] print_req_error: I/O error, dev sdb, sector 441826136
[106070.825163] ata3: EH complete
```
