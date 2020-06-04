From: "utdemir" <utdemir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libusb1: Fix for pkgsMusl
Date: Thu, 04 Jun 2020 00:45:25 +0000
Message-ID: <88692.c638533831@nixpkgs.nixlore.dev>
In-Reply-To: <88692@nixpkgs.nixlore.dev>
References: <88692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88692#issuecomment-638533831
X-GitHub-Login: utdemir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tested that this evaluates & builds on NixOS, however I do not know a way to check functionality.

I was hoping that this would fix the issue https://github.com/NixOS/nixpkgs/issues/89246, but seems like it doesn't. Just posting here because there is a chance that it still is relevant, because `libusb` is on the traceback.
