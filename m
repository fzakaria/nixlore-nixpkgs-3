From: "dufresnep" <dufresnep@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: A PAE processor need to be declared for the VirtualBox application
Date: Mon, 03 Mar 2014 16:51:03 +0000
Message-ID: <1871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1871
X-GitHub-Login: dufresnep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(Now about 3 days) Yesterday I downloaded nixos-13.10.35663.bc3f4f3-i686-linux Open Virtualization Format Archive, but it did not start. The error message stated that it had to be stopped because trying to enable PAE over a virtual processor that does not have this feature.

Fixing it was as easy as marking the processor as a PAE/NX processor in the configuration. But I believed it would be better if the shipped OVF archive would have it already set that way.

I am using VirtualBox 4.3.8 (downloaded yesterday too).

---
GitHub: https://github.com/NixOS/nixpkgs/issues/1871
