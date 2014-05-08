From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fetchurl: add code to clean changing stuff from patches
Date: Thu, 08 May 2014 11:56:25 +0000
Message-ID: <2570.c42541325@nixpkgs.nixlore.dev>
In-Reply-To: <2570@nixpkgs.nixlore.dev>
References: <2570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2570#issuecomment-42541325
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, I think the autodetection is hacky :-P I don't think fetchurl should detect that you're trying to download a Github patch.

Also, if Github really keeps changing the format of patches, then we can't really win this. I.e., we shouldn't fetch dynamically generated patches from Github but store them somewhere else.
