From: "Maxwell-lt" <Maxwell-lt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package Request: SVPManager
Date: Tue, 20 Oct 2020 04:48:24 +0000
Message-ID: <64344.c712586030@nixpkgs.nixlore.dev>
In-Reply-To: <64344@nixpkgs.nixlore.dev>
References: <64344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/64344#issuecomment-712586030
X-GitHub-Login: Maxwell-lt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm interested in using SVP, and I've made some progress packaging it. So far I have a derivation that unpacks and `patchelf`s all the binaries, but I'm still unable to get SVPManager to actually launch.

When running SVPManager, it crashes with an error that appears to be from Zenity, `This option is not available. Please see --help for all possible usages.` I don't really know how to track down the cause of this issue, but the command itself found using strace seems to be okay.
