From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/kresd: support DNS-over-HTTPS
Date: Sat, 31 Aug 2019 16:56:33 +0000
Message-ID: <67829.c526847100@nixpkgs.nixlore.dev>
In-Reply-To: <67829@nixpkgs.nixlore.dev>
References: <67829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67829#issuecomment-526847100
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On a quick glance this doesn't seem bad, except it's missing the `extraFeatures` override, without which the module won't load AFAIK.

BTW, why do you think it would be better not to add the support? (with default off)  Trying not to encourage this protocol?  _I'm not really happy with DoH myself, so in the end I hesitated and haven't added a similar change so far._
