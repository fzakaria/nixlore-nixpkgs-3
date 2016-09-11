From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wget and curl do not have letsencrypt ca accessible.
Date: Sun, 11 Sep 2016 17:13:04 +0000
Message-ID: <18411.c246191490@nixpkgs.nixlore.dev>
In-Reply-To: <18411@nixpkgs.nixlore.dev>
References: <18411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18411#issuecomment-246191490
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, I also ended up with the quote you made. I suppose Firefox does some magic to find the intermediate certificates, as the required roots _are_ in our trust store.
