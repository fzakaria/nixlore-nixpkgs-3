From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Use openssl 1.1 by default
Date: Thu, 15 Feb 2018 14:03:34 +0000
Message-ID: <22357.c365936025@nixpkgs.nixlore.dev>
In-Reply-To: <22357@nixpkgs.nixlore.dev>
References: <22357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22357#issuecomment-365936025
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ruby changes in; Hydra's working on updated binaries, so we can test more easily.  @zimbatm: ruby 2.3 is kept, so the preferred way is to make it use older openssl?  I suppose "we" don't like the current state in this branch: succeeding build with no openssl support.
