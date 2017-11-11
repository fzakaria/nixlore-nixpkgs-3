From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lkl: 2017-10-18 -> 2017-11-10, make-disk-image: do not fake time for cptofs
Date: Sat, 11 Nov 2017 20:40:42 +0000
Message-ID: <31537.c343692729@nixpkgs.nixlore.dev>
In-Reply-To: <31537@nixpkgs.nixlore.dev>
References: <31537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31537#issuecomment-343692729
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I presume `faketime` on mkfs affects the timestamp of `/lost+found`. But IIRC it's impossible to make binary-reproducible ext4 images no matter flags you pass to mkfs (unless the situation has changed).
