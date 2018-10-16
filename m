From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Azure version of NixOS blob
Date: Tue, 16 Oct 2018 10:23:34 +0000
Message-ID: <36262.c430184787@nixpkgs.nixlore.dev>
In-Reply-To: <36262@nixpkgs.nixlore.dev>
References: <36262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36262#issuecomment-430184787
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, so building the image seems easy enough, and we [have some of the scripts in repo](https://github.com/nixos/nixpkgs/tree/master/nixos/maintainers/scripts/azure/).  Upload to https://nixos.blob.core.windows.net/images is probably just a matter of some credentials that someone in here has.  Still, all this is probably of little value unless we do at least some basic testing before upload (even automatic tests would seem sufficient).
