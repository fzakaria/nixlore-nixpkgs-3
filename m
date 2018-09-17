From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libgcc_s is from bootstrap tools??
Date: Mon, 17 Sep 2018 10:04:33 +0000
Message-ID: <36947.c421952885@nixpkgs.nixlore.dev>
In-Reply-To: <36947@nixpkgs.nixlore.dev>
References: <36947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36947#issuecomment-421952885
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

First should be tarball upload, then pushing the equivalent of https://github.com/dezgeg/nixpkgs/commit/2dff64ec69ddf3fc6f90f36453d7b8a8cd79077c (with different URLs) to staging branch(es) to rebuild the world, and finally merging to the main branch(es).
