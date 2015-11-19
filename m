From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/39] buildPythonPackage: use wheels internally
Date: Thu, 19 Nov 2015 08:44:43 +0000
Message-ID: <11086.c157990817@nixpkgs.nixlore.dev>
In-Reply-To: <11086@nixpkgs.nixlore.dev>
References: <11086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11086#issuecomment-157990817
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

lxml: https://headcounter.org/hydra/build/785937/nixlog/1/raw

Another error I've seen quite often, is that packages fail to successfully
import numpy.
Actually, it seems to occur even more than the one above:
pysoundfile: https://headcounter.org/hydra/build/779197/nixlog/2/raw
matplotlib: https://headcounter.org/hydra/build/781259/nixlog/1/raw
bottleneck: https://headcounter.org/hydra/build/785443/nixlog/1/raw
Basically any package depending on numpy has this.

On Thu, Nov 19, 2015 at 9:37 AM, Domen Kožar notifications@github.com
wrote:

> @FRidh https://github.com/FRidh can you give a simple example package?
> 
> —
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/pull/11086#issuecomment-157989580.
