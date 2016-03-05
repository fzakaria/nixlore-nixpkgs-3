From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS manual has incorrect information regarding the configuration of the GRUB bootloader image
Date: Sat, 05 Mar 2016 23:41:51 +0000
Message-ID: <4911.c192761178@nixpkgs.nixlore.dev>
In-Reply-To: <4911@nixpkgs.nixlore.dev>
References: <4911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4911#issuecomment-192761178
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(triage) Hasn’t been fixed. Should we just update the option to say what the manpage says? I’m not sure if the config really points to `GRUB_BACKGROUND`, I haven’t found traces of that. I think it quite literally compiles to an xml-tag `<splashImage>`.
