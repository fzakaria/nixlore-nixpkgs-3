From: "ikervagyok" <ikervagyok@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Request: tmpOnTmpfs size option
Date: Sat, 13 Apr 2019 08:24:03 +0000
Message-ID: <23912.c482788624@nixpkgs.nixlore.dev>
In-Reply-To: <23912@nixpkgs.nixlore.dev>
References: <23912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23912#issuecomment-482788624
X-GitHub-Login: ikervagyok
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@timokau i don't find that conversation atm (discussion was probably on irc?). anyway, my "fix" was too liberal in
1. what it accepts as input (bool and string) and
2. it didn't reuse the original systemd template/unit file.
feel free to reuse this as a basis for your own pr or give me pointers how i could do that in a few lines and without messing around with the `fileSystems."/tmp"` option.

maybe i'll try a pr with the `fileSystems."/tmp"` solution, but thats more of a hack. thanks for the reminder, that this is still an issue.
