From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Allow platform compatibility to be queried on packages
Date: Fri, 13 Jan 2017 07:13:49 +0000
Message-ID: <21845.c272376862@nixpkgs.nixlore.dev>
In-Reply-To: <21845@nixpkgs.nixlore.dev>
References: <21845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21845#issuecomment-272376862
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That `isCompatible` function won't work, as evaluating `pkg.meta` throws the error already.  It would be best if we could avoid throwing on `meta`, though it might be nontrivial to implement.
