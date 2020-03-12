From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonMinimal: don't include site-customise
Date: Thu, 12 Mar 2020 13:47:53 +0000
Message-ID: <82405.c598194936@nixpkgs.nixlore.dev>
In-Reply-To: <82405@nixpkgs.nixlore.dev>
References: <82405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82405#issuecomment-598194936
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note this would break `python.buildEnv` / `python.withPackages`. I suppose that is fine for this Python because its not intended for use with packages anyway.
