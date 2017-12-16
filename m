From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] camlistore: 0.9 -> perkeep 20170505
Date: Sat, 16 Dec 2017 13:56:56 +0000
Message-ID: <32697.c352185091@nixpkgs.nixlore.dev>
In-Reply-To: <32697@nixpkgs.nixlore.dev>
References: <32697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32697#issuecomment-352185091
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As discussed on IRC, this error is caused by running Go tests on unionfs-fuse filesystem.
