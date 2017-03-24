From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rstudio: issues with darwin frameworks
Date: Fri, 24 Mar 2017 16:36:18 +0000
Message-ID: <24237.c289074572@nixpkgs.nixlore.dev>
In-Reply-To: <24237@nixpkgs.nixlore.dev>
References: <24237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24237#issuecomment-289074572
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think AE.framework only appeared in the 10.11 SDK, which we haven't packaged yet because of some trickiness around CoreFoundation. How essential is the AE support to rstudio? Can it be built without it for now?
