From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/file-roller: init
Date: Sat, 19 Jan 2019 00:49:32 +0000
Message-ID: <54284.c455732286@nixpkgs.nixlore.dev>
In-Reply-To: <54284@nixpkgs.nixlore.dev>
References: <54284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54284#issuecomment-455732286
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, especially since everything is D-Bus activatable these days.

I am slightly confused by the fact that some D-Bus services seem to work even when only in `environment.systemPackages` (e.g. dconf). Anyone knows why?
