From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unbound: 1.8.0 -> 1.8.1
Date: Wed, 31 Oct 2018 11:51:09 +0000
Message-ID: <49246.c434658195@nixpkgs.nixlore.dev>
In-Reply-To: <49246@nixpkgs.nixlore.dev>
References: <49246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49246#issuecomment-434658195
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

BTW, "you" might be interested in switching unbound's openssl to 1.1.x, e.g. because of [TLS forwarding](https://www.nlnetlabs.nl/bugs-script/show_bug.cgi?id=658#c16).  Well, unless we [switch the default](https://github.com/NixOS/nixpkgs/pull/22357) soon.
