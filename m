From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS python tests intermittently fail with Fatal Python error
Date: Fri, 28 Aug 2020 07:09:49 +0000
Message-ID: <86889.c682367221@nixpkgs.nixlore.dev>
In-Reply-To: <86889@nixpkgs.nixlore.dev>
References: <86889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86889#issuecomment-682367221
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The logging has been moved to use pythons logging module - this should have been fixed by https://github.com/NixOS/nixpkgs/pull/96254.
