From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [19.09] bluez: apply patches for CVE-2020-0556
Date: Sat, 14 Mar 2020 17:17:21 +0000
Message-ID: <82449.c599102440@nixpkgs.nixlore.dev>
In-Reply-To: <82449@nixpkgs.nixlore.dev>
References: <82449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82449#issuecomment-599102440
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@GrahamcOfBorg build bluez bluez-alsa bluzFull bluez-tools

Since we're so close to the 20.03 release and end-of-life for 19.09, I've updated the PR to go with the more conservative approach of backporting the patches to bluez-5.50.
