From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: atom: broken dependencies with nixpkgs-master
Date: Thu, 14 Apr 2016 13:53:06 +0000
Message-ID: <14660.c209953606@nixpkgs.nixlore.dev>
In-Reply-To: <14660@nixpkgs.nixlore.dev>
References: <14660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14660#issuecomment-209953606
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see you dropped `buildEnv` for that use case... but it should be enough to just pass it `extraOutputsToInstall` in similar cases.
