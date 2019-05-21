From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] borgbackup: 1.1.9 -> 1.1.10
Date: Tue, 21 May 2019 09:15:55 +0000
Message-ID: <61793.c494309989@nixpkgs.nixlore.dev>
In-Reply-To: <61793@nixpkgs.nixlore.dev>
References: <61793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61793#issuecomment-494309989
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Announce: https://github.com/borgbackup/borg/releases/tag/1.1.10
Changelog: https://github.com/borgbackup/borg/blob/1.1.10/docs/changes.rst#version-1110-2019-05-16

> bundle latest supported msgpack-python release (0.5.6), remove msgpack-python from setup.py install_requires 

So the python3 override may not be needed anymore.
