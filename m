From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Support bcache volumes in initrd
Date: Sat, 01 Nov 2014 19:59:32 +0000
Message-ID: <4742.c61381070@nixpkgs.nixlore.dev>
In-Reply-To: <4742@nixpkgs.nixlore.dev>
References: <4742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4742#issuecomment-61381070
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I enable it in the same way as other potentially needed modules in initrd -- by adding it to availableKernelModules. This change only adds needed udev rules to support this -- additional switch is not required IMO.
