From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nvidia Driver Failure on GeForce GTX 1050 Ti
Date: Wed, 01 Aug 2018 19:30:28 +0000
Message-ID: <44284.c409693997@nixpkgs.nixlore.dev>
In-Reply-To: <44284@nixpkgs.nixlore.dev>
References: <44284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44284#issuecomment-409693997
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@galaxite it should work with no issues. I have not tried `acpi_rev_override=5`, but this might actually work for you. However, since you are fully disabling the Nvidia card, maybe you should consider another laptop that comes without it. I went with a Precision 7530, Intel card, 32Gb RAM and a Xeon 6 cores and never looked back, it's heavier but it's worth it.
