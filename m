From: "msteen" <msteen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Get navi10 (RX 5700 XT) amdgpu working
Date: Fri, 20 Dec 2019 09:29:27 +0000
Message-ID: <68809.c567857236@nixpkgs.nixlore.dev>
In-Reply-To: <68809@nixpkgs.nixlore.dev>
References: <68809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/68809#issuecomment-567857236
X-GitHub-Login: msteen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@akrger As would I, but note I said that in the context of just getting it to work, i.e. to then get it actually properly fixed:
> so I could at least use the system

I totally forgot about that option and was already happy I finally got higher frame rates on my desktop. I just tested it by temporarily enabling it with `xrandr --output HDMI-A-0 --set TearFree on` and I can clearly see the difference between it being on or off, awesome, thanks for the tip!
