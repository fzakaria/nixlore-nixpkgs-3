From: "badmutex" <badmutex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: amdgpu driver failed to initialize
Date: Wed, 19 Dec 2018 00:59:15 +0000
Message-ID: <52430.c448429818@nixpkgs.nixlore.dev>
In-Reply-To: <52430@nixpkgs.nixlore.dev>
References: <52430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/52430#issuecomment-448429818
X-GitHub-Login: badmutex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yep, updating the firmware derivation to use the above commit worked for me.
