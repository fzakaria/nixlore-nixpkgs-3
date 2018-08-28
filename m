From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] coreutils: split a coreutils-full version
Date: Tue, 28 Aug 2018 21:22:04 +0000
Message-ID: <45720.c416745054@nixpkgs.nixlore.dev>
In-Reply-To: <45720@nixpkgs.nixlore.dev>
References: <45720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45720#issuecomment-416745054
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I chose a generic name `coreutils-full`, as I thought we might make a larger difference between the variants than just openssl &ndash; I immediately removed `share/*` from the default one, and I considered adding selinux to `-full` but there was some error and I didn't want to spend more time on that.  `acl` and `attr` seemed small enough to keep as they are (everywhere except stdenv bootstrap).
