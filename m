From: "bdesham" <bdesham@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] olm: Allow building on Darwin
Date: Mon, 01 Jul 2019 03:26:47 +0000
Message-ID: <63958.c507102752@nixpkgs.nixlore.dev>
In-Reply-To: <63958@nixpkgs.nixlore.dev>
References: <63958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63958#issuecomment-507102752
X-GitHub-Login: bdesham
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@risicle Thank you for mentioning these! Is there a command that will discover such packages or did you just grep the repository for “olm”?

I’ve marked weechat-matrix-bridge and mtxclient broken under Darwin. With that done, nheko will also refuse to build (since it depends on mtxclient)—let me know if that’s sufficient or if I should explicitly mark nheko as broken too.
