From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nomachine-client hash mismatch
Date: Thu, 14 May 2020 20:41:42 +0000
Message-ID: <80577.c628875868@nixpkgs.nixlore.dev>
In-Reply-To: <80577@nixpkgs.nixlore.dev>
References: <80577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/80577#issuecomment-628875868
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yep, this is because NoMachine removes each old release as soon as they make a new one. To combat this, I'll add archive.org to the sources list when the update is done.
