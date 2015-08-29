From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd-timesyncd timesync services crashes with failed assertion
Date: Sat, 29 Aug 2015 06:59:54 +0000
Message-ID: <5913.c135949867@nixpkgs.nixlore.dev>
In-Reply-To: <5913@nixpkgs.nixlore.dev>
References: <5913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5913#issuecomment-135949867
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The commit 5d02c02a9bfd6912e4e0f700b1b35e76d1d6bd3f has been in master for quite a while, and timesyncd seems to work fine now (At least my ARM boards with no battery-backed RTCs are still telling the correct time). This can be closed now.
