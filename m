From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] runInLinuxVM: fix ext4 and crc32c-intel interactions
Date: Fri, 04 May 2018 09:33:36 +0000
Message-ID: <39953.c386550310@nixpkgs.nixlore.dev>
In-Reply-To: <39953@nixpkgs.nixlore.dev>
References: <39953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39953#issuecomment-386550310
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra That won't help. The crc32c-intel module will still get insmod'ed, because we're not applying any of the logic that modprobe does.
