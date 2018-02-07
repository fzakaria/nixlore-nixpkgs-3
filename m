From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot Browse Network Shares in Thunar
Date: Wed, 07 Feb 2018 15:12:40 +0000
Message-ID: <22064.c363799478@nixpkgs.nixlore.dev>
In-Reply-To: <22064@nixpkgs.nixlore.dev>
References: <22064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22064#issuecomment-363799478
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ambrop72 the workaround don't work for me. I can't even mount it manually! (works with other Linux)
```
[davidak@X230:~]$ gvfs-mount smb://10.0.0.4/Archiv </home/davidak/.smbcreds
Error mounting location: Location is not mountable
```
