From: "erikarvstedt" <erikarvstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Minor initrd improvements
Date: Thu, 27 Dec 2018 11:44:43 +0000
Message-ID: <47665.c450135965@nixpkgs.nixlore.dev>
In-Reply-To: <47665@nixpkgs.nixlore.dev>
References: <47665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47665#issuecomment-450135965
X-GitHub-Login: erikarvstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've removed the extra `initrdAvailableKernelModules` entry and filed https://github.com/NixOS/nixpkgs/issues/52962 instead.
The remaining changes should be uncontroversial.
