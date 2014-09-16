From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Firewall: Don't allow traffic during nixos-switch / reload
Date: Tue, 16 Sep 2014 08:02:38 +0000
Message-ID: <4108.c55708938@nixpkgs.nixlore.dev>
In-Reply-To: <4108@nixpkgs.nixlore.dev>
References: <4108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4108#issuecomment-55708938
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What happens if `${script}` fails for any reason? You get locked out from a nixos server?
