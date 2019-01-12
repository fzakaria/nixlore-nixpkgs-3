From: "ck3d" <ck3d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Added some reasonable defaults to LIRC's module
Date: Sat, 12 Jan 2019 11:22:09 +0000
Message-ID: <53795.c453739777@nixpkgs.nixlore.dev>
In-Reply-To: <53795@nixpkgs.nixlore.dev>
References: <53795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53795#issuecomment-453739777
X-GitHub-Login: ck3d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My configuration file looks as follows:
```
[lircd]
driver = ftdi
device = product=0x6015
```
I set none of the default values in my configuration file without any problems. Could you please specify which problems you have?
