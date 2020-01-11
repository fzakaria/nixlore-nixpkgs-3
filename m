From: "bcaccia" <bcaccia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Jack Audio does not present any valid output devices
Date: Sat, 11 Jan 2020 18:37:08 +0000
Message-ID: <74742.c573342970@nixpkgs.nixlore.dev>
In-Reply-To: <74742@nixpkgs.nixlore.dev>
References: <74742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/74742#issuecomment-573342970
X-GitHub-Login: bcaccia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tried the suggested steps:

In qjackctl:

1. Navigated to **Setup > Misc** and disabled "Enable JACK D-Bus interface"
2. **Setup > Settings > Advanced** and in the **Server Prefix** box entered `pasuspender -- jackd"
3. **Setup > Settings > Advanced** and set Output/Input device to be the exact PCH device.

Jack is running but programs like VCV and Reaper are not seeing it.
