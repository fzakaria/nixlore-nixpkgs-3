From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] [wip] codesigning on Darwin
Date: Mon, 10 Sep 2018 05:20:24 +0000
Message-ID: <38624.c419790103@nixpkgs.nixlore.dev>
In-Reply-To: <38624@nixpkgs.nixlore.dev>
References: <38624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38624#issuecomment-419790103
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pretty sure {LL,G}DB need not only a signature but an _entitlement_ (`com.apple.security.cs.debugger`) allowing them to do their dastardly debugging duties
