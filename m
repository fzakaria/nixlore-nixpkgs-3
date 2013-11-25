From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: live cd chrashes when trying to install NixOS (live dvd version nixos-graphical-13.10.35450.912f584-x86_64-linux)
Date: Mon, 25 Nov 2013 06:16:56 +0000
Message-ID: <1224.c29179986@nixpkgs.nixlore.dev>
In-Reply-To: <1224@nixpkgs.nixlore.dev>
References: <1224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1224#issuecomment-29179986
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does the install disk use nouveau. I assumed that it uses the nvidia driver because of nvidiafb who looks like the culprit. I will test disable the nouveau driver and the nvidia driver.
