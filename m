From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulnerability Roundup 16
Date: Thu, 05 Jan 2017 07:50:00 +0000
Message-ID: <21642.c270583801@nixpkgs.nixlore.dev>
In-Reply-To: <21642@nixpkgs.nixlore.dev>
References: <21642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21642#issuecomment-270583801
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately we can't just replace `pycrypto` with `pycryptodome`. In the long run we do have to get rid of that package which likely means updating a lot of dependents.
