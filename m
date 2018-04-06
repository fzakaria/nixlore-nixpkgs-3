From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Keyboard layout defaults to QWERTY in display managers
Date: Fri, 06 Apr 2018 11:38:30 +0000
Message-ID: <38481.c379228062@nixpkgs.nixlore.dev>
In-Reply-To: <38481@nixpkgs.nixlore.dev>
References: <38481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38481#issuecomment-379228062
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It works for me even in ligthdm:

![screenshot from 2018-04-06 13-29-46](https://user-images.githubusercontent.com/705123/38418945-a816f4f8-399e-11e8-9b16-93afbf809919.png)

SLIM does not seem to support non-ASCII characters but the layout is still cz, not us.

SDDM showed only US flag when it started, but once I pressed any key, the flag was immediately replaced with the correct one:

![screenshot from 2018-04-06 13-35-24](https://user-images.githubusercontent.com/705123/38419159-a1632a7c-399f-11e8-9084-8c02300ad8dc.png)

I nuked the VM drive each time; using nixpkgs 56fb68dcef494b7cdb3e09362d67836b8137019c.
