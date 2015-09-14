From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Zero Hydra Failures for release-15.09
Date: Mon, 14 Sep 2015 10:43:01 +0000
Message-ID: <9471.c140033903@nixpkgs.nixlore.dev>
In-Reply-To: <9471@nixpkgs.nixlore.dev>
References: <9471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9471#issuecomment-140033903
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Perhaps a related issue: warnings on using of deprecated attributes, discussed at 8e8e23de33. The main problem there is the inability to completely distinguish listing of available packages from instantiating some explicitly.
