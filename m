From: "madjam002" <madjam002@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: firmwareLinuxNonfree 2019-07-17 breaks iwlwifi
Date: Wed, 01 Jan 2020 15:37:52 +0000
Message-ID: <66575.c570062308@nixpkgs.nixlore.dev>
In-Reply-To: <66575@nixpkgs.nixlore.dev>
References: <66575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/66575#issuecomment-570062308
X-GitHub-Login: madjam002
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've just upgraded my 19.09 system which uses `linuxPackages_latest` and switched onto Kernel 5.4.6 and I'm getting the exact same error above. I've imported `linuxPackages_5_3` from unstable whilst leaving the rest of my system on 19.09 and it's working fine now.
