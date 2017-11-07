From: "thblt" <thblt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_fwupd:_0.9.6_=E2=86=92_1.0.1?=
Date: Tue, 07 Nov 2017 19:41:36 +0000
Message-ID: <30252.c342598512@nixpkgs.nixlore.dev>
In-Reply-To: <30252@nixpkgs.nixlore.dev>
References: <30252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30252#issuecomment-342598512
X-GitHub-Login: thblt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I haven't tested this.  There was at least one possible updates, firmware to 1.5, which I ended up doing directly from the BIOS (sorry, it was a bit urgent,  I would have waited otherwise).  It appears in `/var/lib/fwupd/remotes.d/metadata.xml.gz`:
``` xml
<component type="firmware">
    <id>com.dell.uefi34578c72.firmware</id>
    <name>XPS 15 9560/Precision 5520 System Update</name>
    <summary>Firmware for the Dell XPS 15 9560/Precision 5520</summary>
    <developer_name>Dell Inc.</developer_name>
    <project_license>proprietary</project_license>
    <description><p>Updating the system firmware improves performance.</p></description>
    <url type="homepage">http://support.dell.com/</url>
    <releases>
      <release version="66816" timestamp="1504150320">
        <size type="installed">10334313</size>
        <size type="download">10051765</size>
        <location>https://fwupd.org/downloads/e69073e5403ee433ddfdd40b53781e91074b07b2-firmware_XPS_9560_1_5_0.wu.cab</location>
        <checksum filename="e69073e5403ee433ddfdd40b53781e91074b07b2-firmware_XPS_9560_1_5_0.wu.cab" target="container" type="sha1">dd472551e4c6f80c5cfd0ffcb3f477ef120fe358</checksum>
        <checksum filename="firmware.bin" target="content" type="sha1">e05410c1cd3c96e0f5cafa5e29c59ab1f88f601b</checksum>
      </release>
```
