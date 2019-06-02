From: "ambrop72" <ambrop72@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: VirtualBoxOVA does not work for more than 64gb baseImageSize
Date: Sun, 02 Jun 2019 13:38:23 +0000
Message-ID: <59867.c498032264@nixpkgs.nixlore.dev>
In-Reply-To: <59867@nixpkgs.nixlore.dev>
References: <59867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/59867#issuecomment-498032264
X-GitHub-Login: ambrop72
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why is `cptofs` being used here (specifically in `make-disk-image`)? It's anyway running in `runInLinuxVM` so couldn't we just mount the filesystem and `cp`?
