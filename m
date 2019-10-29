From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Run NixOS tests on Darwin
Date: Tue, 29 Oct 2019 10:02:46 +0000
Message-ID: <64578.c547344863@nixpkgs.nixlore.dev>
In-Reply-To: <64578@nixpkgs.nixlore.dev>
References: <64578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/64578#issuecomment-547344863
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This would be great for testing [arion](https://github.com/hercules-ci/arion) on darwin.
The arion command should run on darwin but requires a linux builder and a docker host for a complete test. A NixOS test with a darwin test driver is perfect for this.
