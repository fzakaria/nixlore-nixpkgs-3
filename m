From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rapid-photo-downloader / rawkit: fails to build
Date: Mon, 04 Mar 2019 14:50:30 +0000
Message-ID: <56815.c469279439@nixpkgs.nixlore.dev>
In-Reply-To: <56815@nixpkgs.nixlore.dev>
References: <56815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56815#issuecomment-469279439
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I fixed rawkit in 35848d284b4d2ff8b5ebbb788104d2c170f76578.
However, rapid-photo-downloader still fails, probably due to the changes made in https://github.com/NixOS/nixpkgs/pull/54182. I do not currently have time to fix this.
cc @jfrankenau
