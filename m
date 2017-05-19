From: "fadenb" <fadenb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] azure-image: remove qemu-220
Date: Fri, 19 May 2017 11:47:34 +0000
Message-ID: <25661.r39174231@nixpkgs.nixlore.dev>
In-Reply-To: <25661@nixpkgs.nixlore.dev>
References: <25661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25661#pullrequestreview-39174231
X-GitHub-Login: fadenb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I finally found the time to test this PR. As expected the produced image was not accepted by Azure:

        The VHD for disk 'nixosVMelasticosdisk' with blob https://somename.blob.core.windows.net/graylog-images/nixosVM-elastic-0-osdisk.vhd has an unsupported virtual size of 30720.375 MB. The size must be a whole number in (MBs).
