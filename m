From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Chromium and Google Chrome need new maintainers
Date: Sat, 25 Jan 2020 07:49:34 +0000
Message-ID: <78450.c578385774@nixpkgs.nixlore.dev>
In-Reply-To: <78450@nixpkgs.nixlore.dev>
References: <78450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/78450#issuecomment-578385774
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>Unfortunately the build requirements for Chromium are quite demanding ([source](https://chromium.googlesource.com/chromium/src/+/master/docs/linux/build_instructions.md#system-requirements)):
>> - A 64-bit Intel machine with at least 8GB of RAM. More than 16GB is highly recommended.
>> - At least 100GB of free disk space.
>Which means this requires some dedication and hardware.

The 100GiB bit, fortunately, seems to be «we have no idea and you cannot make us care» — Chromium seems to build fine (in a day or so) on my 30GiB /tmp (which is not completely empty).
