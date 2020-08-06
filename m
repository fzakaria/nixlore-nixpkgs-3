From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zfs-import services do not wait for LUKS devices to be opened (need a cryptsetup.target)
Date: Thu, 06 Aug 2020 11:38:28 +0000
Message-ID: <31258.c669875805@nixpkgs.nixlore.dev>
In-Reply-To: <31258@nixpkgs.nixlore.dev>
References: <31258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31258#issuecomment-669875805
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, on a second thought, adding `cryptsetup.target` to the zfs services might still be necessary - and isn't done currently.
