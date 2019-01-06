From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: make checkInputs native
Date: Sun, 06 Jan 2019 18:31:28 +0000
Message-ID: <53440.c451763417@nixpkgs.nixlore.dev>
In-Reply-To: <53440@nixpkgs.nixlore.dev>
References: <53440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53440#issuecomment-451763417
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How do we do something like this, for just the `checkPhase`, without defining it in the `checkPhase`?

Perhaps we just do that for now, and not worry about the emulator case. Otherwise, perhaps `PATH=$HOST_PATH:$PATH ` and `wine` are "emulators", except this isn't an immediate useful insight as they are invoked differently.
