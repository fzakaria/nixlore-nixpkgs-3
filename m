From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] woeusb,jetbrains,ark: prune p7zip
Date: Fri, 01 May 2020 20:09:10 +0000
Message-ID: <86497.c622545208@nixpkgs.nixlore.dev>
In-Reply-To: <86497@nixpkgs.nixlore.dev>
References: <86497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86497#issuecomment-622545208
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

woeusb -> patch using 7z is broken now, though there's a warning about that [1]
jetbrains -> didn't find anything using 7z during the build 
ark -> pretty sure it'll search the `$PATH` anyway

[1] https://github.com/slacka/WoeUSB/blob/f21bb19e6aa575682b84c4e909e6509b04aa58e2/src/woeusb#L1571
