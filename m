From: "bnikolic" <bnikolic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swig: Incorrect detection of system-wide TCL
Date: Tue, 01 Mar 2016 09:09:26 +0000
Message-ID: <12814.c190624770@nixpkgs.nixlore.dev>
In-Reply-To: <12814@nixpkgs.nixlore.dev>
References: <12814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12814#issuecomment-190624770
X-GitHub-Login: bnikolic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure what the underlying reason is. However, as tcl is not listed as a buildInput I think it is OK to configure --without-tcl
