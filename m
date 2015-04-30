From: "codyopel" <codyopel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Brother MFC7860DW cups lpr wrapper drivers.
Date: Thu, 30 Apr 2015 05:07:08 +0000
Message-ID: <7596.c97664149@nixpkgs.nixlore.dev>
In-Reply-To: <7596@nixpkgs.nixlore.dev>
References: <7596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7596#issuecomment-97664149
X-GitHub-Login: codyopel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From what I can tell you are using a printer specific driver, but it looks like Brother offers a 'Generic LPR Driver' that at a glance should support all current Brother models, and same for the cups wrapper.  It would be better to use these if they work, rather than including a separate package from each printer model unless necessary.  I will look into it further if I get a chance.
