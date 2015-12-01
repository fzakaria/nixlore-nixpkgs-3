From: "avnik" <avnik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Qtile rework
Date: Tue, 01 Dec 2015 12:29:43 +0000
Message-ID: <11386.c160954352@nixpkgs.nixlore.dev>
In-Reply-To: <11386@nixpkgs.nixlore.dev>
References: <11386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11386#issuecomment-160954352
X-GitHub-Login: avnik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lethalman I still thinking about generalized way to save $0 and altered variables in wrapProgram, and put restore_os_environment to sitecustomize.py for example (I think tainting environment by python is more common issue)
