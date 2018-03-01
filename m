From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dhcp: 4.3.4 -> 4.3.6
Date: Thu, 01 Mar 2018 15:52:50 +0000
Message-ID: <33620.c369636087@nixpkgs.nixlore.dev>
In-Reply-To: <33620@nixpkgs.nixlore.dev>
References: <33620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33620#issuecomment-369636087
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.33620&attempt_id=d696c0f6-7f8d-4ec6-934a-0beedc14125c)

Partial log (click to expand)
```
shrinking /nix/store/g8pw2r0xw88xa24p4wf8imfvabq723ka-dhcp-4.3.6-P1/sbin/dhcrelay
shrinking /nix/store/g8pw2r0xw88xa24p4wf8imfvabq723ka-dhcp-4.3.6-P1/sbin/dhcpd
shrinking /nix/store/g8pw2r0xw88xa24p4wf8imfvabq723ka-dhcp-4.3.6-P1/sbin/dhclient
gzipping man pages under /nix/store/g8pw2r0xw88xa24p4wf8imfvabq723ka-dhcp-4.3.6-P1/share/man/
strip is /nix/store/ki5nz16mh8h8qngsxi6wfr38ifzi064i-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/g8pw2r0xw88xa24p4wf8imfvabq723ka-dhcp-4.3.6-P1/lib  /nix/store/g8pw2r0xw88xa24p4wf8imfvabq723ka-dhcp-4.3.6-P1/bin  /nix/store/g8pw2r0xw88xa24p4wf8imfvabq723ka-dhcp-4.3.6-P1/sbin 
patching script interpreter paths in /nix/store/g8pw2r0xw88xa24p4wf8imfvabq723ka-dhcp-4.3.6-P1
/nix/store/g8pw2r0xw88xa24p4wf8imfvabq723ka-dhcp-4.3.6-P1/sbin/.dhclient-script-wrapped: interpreter directive changed from "/bin/bash" to "/nix/store/3h5ws22zd5cszwxajms8f5hkv4v3pvzc-bash-4.4-p12/bin/bash"
checking for references to /tmp/nix-build-dhcp-4.3.6-P1.drv-0 in /nix/store/g8pw2r0xw88xa24p4wf8imfvabq723ka-dhcp-4.3.6-P1...
moving /nix/store/g8pw2r0xw88xa24p4wf8imfvabq723ka-dhcp-4.3.6-P1/sbin/* to /nix/store/g8pw2r0xw88xa24p4wf8imfvabq723ka-dhcp-4.3.6-P1/bin
```
