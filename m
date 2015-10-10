From: "jraygauthier" <jraygauthier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Brother MFC7860DW cups lpr wrapper drivers.
Date: Sat, 10 Oct 2015 19:18:21 +0000
Message-ID: <7596.c147118309@nixpkgs.nixlore.dev>
In-Reply-To: <7596@nixpkgs.nixlore.dev>
References: <7596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7596#issuecomment-147118309
X-GitHub-Login: jraygauthier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi again @codyopel ,

yes generic driver work fine. These are the ones I use right now. 

I read the following blog post about patching issues with hardcoded paths
in executable: http://blog.lastlog.de/posts/creative_packaging_in_nixpkgs/.

I think this is the way to go.
