From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] make-disk-image: change to be less VM-centric
Date: Mon, 24 Apr 2017 02:31:18 +0000
Message-ID: <24964.c296510896@nixpkgs.nixlore.dev>
In-Reply-To: <24964@nixpkgs.nixlore.dev>
References: <24964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24964#issuecomment-296510896
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, removed the call to `activate`, so I'll merge now. Going to be making a few more commits in next few days adding some tests and switching some of the other image builders to use this.
