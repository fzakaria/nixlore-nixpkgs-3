From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pbr: 1.8.1 -> 2.0.0
Date: Thu, 04 May 2017 10:27:13 +0000
Message-ID: <24765.c299148550@nixpkgs.nixlore.dev>
In-Reply-To: <24765@nixpkgs.nixlore.dev>
References: <24765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24765#issuecomment-299148550
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, this is going to stay. Having multiple packages is an absolute last resort, and with a package like pbr that is going to cause a lot of problems because it is used a lot. From the Hydra build I ran it seems we nowadays have about the same amount of failures as before.
