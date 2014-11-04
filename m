From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: environment: Add environment.noDefaultNixPath option.
Date: Tue, 04 Nov 2014 21:21:27 +0000
Message-ID: <4836.c61716664@nixpkgs.nixlore.dev>
In-Reply-To: <4836@nixpkgs.nixlore.dev>
References: <4836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4836#issuecomment-61716664
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What about `environment.sessionVariables.NIX_PATH = mkForce ....`
