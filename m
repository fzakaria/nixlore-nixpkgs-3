From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add Subdownloader
Date: Wed, 21 Jan 2015 18:34:47 +0000
Message-ID: <5667.c70894185@nixpkgs.nixlore.dev>
In-Reply-To: <5667@nixpkgs.nixlore.dev>
References: <5667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5667#issuecomment-70894185
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- It might be better to use something else than md5 hashes, as they're deprecated #4491.
- It looks like some packages would like to use a variant of `buildPythonPackage` (without `--old-and-unmanageable`). If that's likely to occur again (or does already), wouldn't it be better to make `buildPythonPackage` parametrizable in some way to allow it? I know very little about python; CC @iElectric or other pythons?
