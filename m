From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos:release-18.03:nixos.ova.x86_64-linux is blocking the channel
Date: Thu, 03 May 2018 22:11:04 +0000
Message-ID: <39946.c386452683@nixpkgs.nixlore.dev>
In-Reply-To: <39946@nixpkgs.nixlore.dev>
References: <39946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39946#issuecomment-386452683
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

linux 4.14.38 -> 4.14.39 appears to be the cause:

f92ab67fa51b24e159cf5dc6d770be34582001e5 d9c575be8227b0d9e444575a189a82e21d427ce8
