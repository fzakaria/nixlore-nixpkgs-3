From: "Radvendii" <Radvendii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: android-studio requires KVM?
Date: Mon, 18 Jun 2018 17:41:47 +0000
Message-ID: <41703.c398136823@nixpkgs.nixlore.dev>
In-Reply-To: <41703@nixpkgs.nixlore.dev>
References: <41703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41703#issuecomment-398136823
X-GitHub-Login: Radvendii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, I *think* I've managed to narrow it down to a range of 4 PIDs (those are the ones that connected when I tried to start the emulator from the UI), which gives me 1300 lines of `strace` to look through. I'm not sure what I'm looking for though, given that "kvm" never comes up.
