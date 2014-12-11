From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Multiple xorg CVE
Date: Thu, 11 Dec 2014 10:28:32 +0000
Message-ID: <5292.c66599814@nixpkgs.nixlore.dev>
In-Reply-To: <5292@nixpkgs.nixlore.dev>
References: <5292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5292#issuecomment-66599814
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We could use the RC 1.16.2.901 for the time being, as it contains all the fixes. Fortunately only the X server is affected, which causes practically no rebuilds. I didn't rush, as the the CVE claimed the risk is low if using `-nolisten TCP`, and we do that by default.
