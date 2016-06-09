From: "obadz" <obadz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xfce4-power-man crash on resume from suspend
Date: Thu, 09 Jun 2016 11:49:08 +0000
Message-ID: <8595.c224872360@nixpkgs.nixlore.dev>
In-Reply-To: <8595@nixpkgs.nixlore.dev>
References: <8595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8595#issuecomment-224872360
X-GitHub-Login: obadz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have this exact problem on latest unstable:

```
May 30 13:00:12 kernel: xfce4-power-man[1891]: segfault at 0 ip 00007fce6a8a97c6 sp 00007ffe020661e8 error 4 in libc-2.23.so[7fce6a82b000+198000]
May 30 16:45:27 kernel: xfce4-power-man[1407]: segfault at 0 ip 00007fb73c5cc7c6 sp 00007ffe5e573ce8 error 4 in libc-2.23.so[7fb73c54e000+198000]
Jun 03 18:22:05 kernel: xfce4-power-man[1455]: segfault at 0 ip 00007f85ae6c97c6 sp 00007ffcccf13ad8 error 4 in libc-2.23.so[7f85ae64b000+198000]
```
