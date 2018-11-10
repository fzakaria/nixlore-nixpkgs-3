From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] deepin: add update script and update some packages
Date: Sat, 10 Nov 2018 14:09:29 +0000
Message-ID: <49499.c437586428@nixpkgs.nixlore.dev>
In-Reply-To: <49499@nixpkgs.nixlore.dev>
References: <49499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49499#issuecomment-437586428
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>The polkit agent still fails to build and as a result also deepin.dpa-ext-gnomekeyring.
Is this a known issue?

Packages `deepin.dde-polkit-agent` and `deepin.dpa-ext-gnomekeyring` are being removed because they are obsolete.
