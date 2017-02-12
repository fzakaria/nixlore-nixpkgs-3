From: "RonnyPfannschmidt" <RonnyPfannschmidt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pythonPackages.argparse was blocking 16.09 channel update
Date: Sun, 12 Feb 2017 10:55:19 +0000
Message-ID: <22697.c279210449@nixpkgs.nixlore.dev>
In-Reply-To: <22697@nixpkgs.nixlore.dev>
References: <22697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22697#issuecomment-279210449
X-GitHub-Login: RonnyPfannschmidt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh since unittest2 has a python2.6 only dependency on argparse, it may help to make argparse a python 2.6 only dependency at first
