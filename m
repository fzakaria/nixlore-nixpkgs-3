From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos docs: add release manager section
Date: Wed, 01 Nov 2017 13:06:47 +0000
Message-ID: <31064.c341100893@nixpkgs.nixlore.dev>
In-Reply-To: <31064@nixpkgs.nixlore.dev>
References: <31064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31064#issuecomment-341100893
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Immutability: perhaps it would be best to make them *explicitly* versioned, e.g. RFC 15.1 or something.  My experience with IETF RFCs is that all those different numbers are hard to remember, so I'd prefer to minimize their amount, say that "15.x" will describe our release managers forever...
