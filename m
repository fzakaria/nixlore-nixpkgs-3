From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wget and curl do not have letsencrypt ca accessible.
Date: Sun, 11 Sep 2016 15:23:50 +0000
Message-ID: <18411.c246185982@nixpkgs.nixlore.dev>
In-Reply-To: <18411@nixpkgs.nixlore.dev>
References: <18411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18411#issuecomment-246185982
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The default nixos certificates, located on `/etc/ssl/certs/ca-certificates.crt`, are extracted from the default `nss`. I thought that's the same list that Mozilla upstream uses by default, ~~but apparently not~~.
