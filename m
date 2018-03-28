From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Raspberry Pi 3 Support
Date: Wed, 28 Mar 2018 19:54:43 +0000
Message-ID: <22014.c377015004@nixpkgs.nixlore.dev>
In-Reply-To: <22014@nixpkgs.nixlore.dev>
References: <22014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22014#issuecomment-377015004
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bachp Yes, the answer currently is essentially 'not implemented yet'. To upgrade the firmware, replace these files in `/boot` with new versions: `bootcode.bin  fixup_cd.dat  fixup.dat  fixup_db.dat  fixup_x.dat  start_cd.elf  start_db.elf  start.elf  start_x.elf`
