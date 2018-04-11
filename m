From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packaging up labelImg
Date: Wed, 11 Apr 2018 05:44:36 +0000
Message-ID: <38716.c380334295@nixpkgs.nixlore.dev>
In-Reply-To: <38716@nixpkgs.nixlore.dev>
References: <38716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38716#issuecomment-380334295
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is there a way to hook into that wrapper, or is the correct way to wrap the wrapper?

From the Nixpkgs manual:

> makeWrapperArgs: A list of strings. Arguments to be passed to makeWrapper, which wraps generated binaries. By default, the arguments to makeWrapper set PATH and PYTHONPATH environment variables before calling the binary. Additional arguments here can allow a developer to set environment variables which will be available when the binary is run. For example, makeWrapperArgs = ["--set FOO BAR" "--set BAZ QUX"].
