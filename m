From: "exarkun" <exarkun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] tahoe-lafs: clean up inputs
Date: Thu, 11 Apr 2019 16:48:47 +0000
Message-ID: <59231.c482196095@nixpkgs.nixlore.dev>
In-Reply-To: <59231@nixpkgs.nixlore.dev>
References: <59231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59231#issuecomment-482196095
X-GitHub-Login: exarkun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay.  Here's an update that only:
* drops unzip and numpy buildInputs
* moves check-only mock input to checkInputs

I verified that this builds (thus, check passes) but I didn't try running the software yet.
