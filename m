From: "taku0" <taku0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [android-sdk] Trying to run an AVD results in a permission denied error (qemu needs RW?)
Date: Sat, 15 Oct 2016 14:26:46 +0000
Message-ID: <19452.c253987422@nixpkgs.nixlore.dev>
In-Reply-To: <19452@nixpkgs.nixlore.dev>
References: <19452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19452#issuecomment-253987422
X-GitHub-Login: taku0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reproduced. I could start emulator before, but I cannot start it now.

For manual invocation of emulators from a terminal, we can specify a writable image with `-system` option, but can we work around this issue with AVD Manager?
