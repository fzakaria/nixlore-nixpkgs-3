From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/corerad: init
Date: Tue, 07 Jan 2020 21:19:20 +0000
Message-ID: <77252.c571777830@nixpkgs.nixlore.dev>
In-Reply-To: <77252@nixpkgs.nixlore.dev>
References: <77252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77252#issuecomment-571777830
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the build command will try to build it for all available runners (x86, arm, and darwin). the test command I think is just a convenience method, which is smart about only targeting linux.

https://github.com/NixOS/ofborg#test-added-2017-11-24
