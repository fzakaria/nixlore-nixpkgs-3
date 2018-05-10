From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos docs: Update installation partitioner instructions
Date: Thu, 10 May 2018 13:04:45 +0000
Message-ID: <39942.c388047239@nixpkgs.nixlore.dev>
In-Reply-To: <39942@nixpkgs.nixlore.dev>
References: <39942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39942#issuecomment-388047239
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@abbradar ~yes it marks it as a EFI system partition.~

This is what happens:

```
Expert command (m for help): A
Partition number (2,3, default 3): 2
The LegacyBIOSBootable flag on partition 2 is enabled now.
```
