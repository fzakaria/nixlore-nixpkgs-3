From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libretro.mame: 2017-03-02 -> 2018-09-13
Date: Fri, 21 Sep 2018 16:59:45 +0000
Message-ID: <47137.c423605180@nixpkgs.nixlore.dev>
In-Reply-To: <47137@nixpkgs.nixlore.dev>
References: <47137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47137#issuecomment-423605180
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unexpected error: command failed with exit code 1 on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47137&attempt_id=bb08028a-4b11-41ac-b0ec-d210b6ac9d32)

Attempted: libretro.mame

Partial log (click to expand)
```
cp: error writing 'mame-9f9e6b6/3rdparty/winpcap/Examples-pcap/sendpack/sendpack.dsp': No space left on device
cp: error writing 'mame-9f9e6b6/3rdparty/winpcap/Examples-pcap/sendpack/sendpack.dsw': No space left on device
cp: error writing 'mame-9f9e6b6/3rdparty/winpcap/Examples-pcap/sendpack/sendpack.vcproj': No space left on device
cp: error writing 'mame-9f9e6b6/3rdparty/winpcap/Examples-remote/MakeAll.sln': No space left on device
cp: error writing 'mame-9f9e6b6/3rdparty/winpcap/Examples-remote/MakeaAll.dsw': No space left on device
cp: error writing 'mame-9f9e6b6/3rdparty/winpcap/Examples-remote/PacketDriver/GetMacAddress/GetMacAddress.c': No space left on device
cp: error writing 'mame-9f9e6b6/3rdparty/winpcap/Examples-remote/PacketDriver/GetMacAddress/GetMacAddress.dsp': No space left on device
cp: error writing 'mame-9f9e6b6/3rdparty/winpcap/Examples-remote/PacketDriver/GetMacAddress/GetMacAddress.vcproj': No space left on device
error (ignored): error while flushing bzip2 file
error: writing to file: No space left on device
```
