From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grub module: add extraInitrd option
Date: Sun, 19 Feb 2017 19:22:26 +0000
Message-ID: <22969.c280941519@nixpkgs.nixlore.dev>
In-Reply-To: <22969@nixpkgs.nixlore.dev>
References: <22969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22969#issuecomment-280941519
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The contents are copied. The cpio format that's used for initrds cannot be mounted as it doesn't support efficient random access.
