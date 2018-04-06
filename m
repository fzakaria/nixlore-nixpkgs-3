From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wireshark-gtk: 2.4.5 -> 2.4.6
Date: Fri, 06 Apr 2018 16:39:02 +0000
Message-ID: <38498.c379308850@nixpkgs.nixlore.dev>
In-Reply-To: <38498@nixpkgs.nixlore.dev>
References: <38498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38498#issuecomment-379308850
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38498&attempt_id=aa146fe1-1e7a-4249-b299-f320b44dc539)

Attempted: wireshark-cli

The following builds were skipped because they don't evaluate on x86_64-darwin: wireshark-qt

Partial log (click to expand)
```
/nix/store/q46lnqckmcddmkrlmhwakgi4vjpx8k5n-wireshark-cli-2.4.6/lib/libwsutil.8.0.0.dylib: fixing dylib
/nix/store/q46lnqckmcddmkrlmhwakgi4vjpx8k5n-wireshark-cli-2.4.6/lib/libwireshark.10.1.6.dylib: fixing dylib
/nix/store/q46lnqckmcddmkrlmhwakgi4vjpx8k5n-wireshark-cli-2.4.6/lib/libwiretap.7.0.6.dylib: fixing dylib
/nix/store/q46lnqckmcddmkrlmhwakgi4vjpx8k5n-wireshark-cli-2.4.6/lib/libwscodecs.1.1.0.dylib: fixing dylib
/nix/store/q46lnqckmcddmkrlmhwakgi4vjpx8k5n-wireshark-cli-2.4.6/lib/libwsutil.8.0.0.dylib: fixing dylib
/nix/store/q46lnqckmcddmkrlmhwakgi4vjpx8k5n-wireshark-cli-2.4.6/lib/libwireshark.10.1.6.dylib: fixing dylib
/nix/store/q46lnqckmcddmkrlmhwakgi4vjpx8k5n-wireshark-cli-2.4.6/lib/libwiretap.7.0.6.dylib: fixing dylib
/nix/store/q46lnqckmcddmkrlmhwakgi4vjpx8k5n-wireshark-cli-2.4.6/lib/libwscodecs.1.1.0.dylib: fixing dylib
/nix/store/q46lnqckmcddmkrlmhwakgi4vjpx8k5n-wireshark-cli-2.4.6/lib/libwsutil.8.0.0.dylib: fixing dylib
/nix/store/q46lnqckmcddmkrlmhwakgi4vjpx8k5n-wireshark-cli-2.4.6
```
