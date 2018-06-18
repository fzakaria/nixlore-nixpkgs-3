From: "Radvendii" <Radvendii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: android-studio requires KVM?
Date: Mon, 18 Jun 2018 16:31:00 +0000
Message-ID: <41703.c398114949@nixpkgs.nixlore.dev>
In-Reply-To: <41703@nixpkgs.nixlore.dev>
References: <41703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41703#issuecomment-398114949
X-GitHub-Login: Radvendii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So it turns out the AVD Manager UI can't be launched from the command line, and there are other unrelated issues I'm getting trying to run the emulator directly. Is there some way I can find the relevant part of the output of `strace -f`? Neither "avd" nor "kvm" appear anywhere in the output.
