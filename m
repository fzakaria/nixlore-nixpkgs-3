From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Use upstream units for mdadm
Date: Thu, 25 Jul 2019 20:18:14 +0000
Message-ID: <65376.c515198366@nixpkgs.nixlore.dev>
In-Reply-To: <65376@nixpkgs.nixlore.dev>
References: <65376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65376#issuecomment-515198366
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested on Intel MSM array, before the patch a reboot was practically guaranteed to start a resync. After the patch and four reboots no more resyncs. I think this is ready.
