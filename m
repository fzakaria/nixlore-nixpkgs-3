From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] numpy/scipy/sqlalchemy: allow defaultversions to be configured
Date: Fri, 22 Apr 2016 18:56:47 +0000
Message-ID: <14833.c213552498@nixpkgs.nixlore.dev>
In-Reply-To: <14833@nixpkgs.nixlore.dev>
References: <14833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14833#issuecomment-213552498
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See https://github.com/NixOS/nixpkgs/pull/14471 about sqlalchemy cleaning.
We had a lot of versions, and some were not needed anymore. If someone does need an older version, then they need to be explicit about it, and maintain that expression or else it will be dropped again. And, you can always maintain an older version locally, right.

I absolutely agree with you that it doesn't win an award for being a pretty solution, but I don't think its too bad either. I will fix the expression in the documentation by replacing it with the one I wrote above.
