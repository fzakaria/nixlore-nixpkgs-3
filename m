From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Setting unFree for overriden, pinned packages
Date: Tue, 13 Sep 2016 22:00:36 +0000
Message-ID: <18527.c246839426@nixpkgs.nixlore.dev>
In-Reply-To: <18527@nixpkgs.nixlore.dev>
References: <18527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18527#issuecomment-246839426
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, if you use this snippet within your `packageOverrides`... but you don't need to inherit the whole config (you can e.g. purge `packageOverrides` from it or something).
