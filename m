From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Awesome 4.3: beautiful.gtk is not supported
Date: Thu, 02 May 2019 22:11:38 +0000
Message-ID: <60538.c488850772@nixpkgs.nixlore.dev>
In-Reply-To: <60538@nixpkgs.nixlore.dev>
References: <60538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60538#issuecomment-488850772
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1. weird how could it shrink?
2. You can use `gappsWrapperArgs` as described in the doc PR to add more options.
3. Yeah, I am aware of that but other than hardcoding the typelibs like we do in GNOME Shell extensions, we do not have anything better at the moment. See https://github.com/NixOS/nixpkgs/issues/60260 for deeper analysis.
