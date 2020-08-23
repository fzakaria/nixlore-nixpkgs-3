From: "golddranks" <golddranks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Raspberry Pi 4 support
Date: Sun, 23 Aug 2020 15:16:51 +0000
Message-ID: <63720.c678786552@nixpkgs.nixlore.dev>
In-Reply-To: <63720@nixpkgs.nixlore.dev>
References: <63720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63720#issuecomment-678786552
X-GitHub-Login: golddranks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Managed to circumvent the Trifecta problem by not using PR #91295. Successfully booted from USB. But I'm encountering a non-fatal error message "mmc0: Timeout waiting for hardware interrupt" that gets printed to the console every few seconds:

![IMG_20200824_001531](https://user-images.githubusercontent.com/2675542/90981987-3f226180-e59f-11ea-9fbb-1c91bf0c7cd2.jpg)
