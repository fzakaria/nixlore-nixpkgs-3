From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: A sensible config.cache in our stdenv to speed up autoconf builds?
Date: Tue, 12 Apr 2016 14:42:19 +0000
Message-ID: <14586.c208940216@nixpkgs.nixlore.dev>
In-Reply-To: <14586@nixpkgs.nixlore.dev>
References: <14586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14586#issuecomment-208940216
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, but we would have to be extra careful for checks that might be invalidated by adding extra build inputs or by setting env vars, etc.
