From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: services.mysql.package needs to be set, but does not appear in man configuration.nix
Date: Mon, 25 Jun 2018 08:26:32 +0000
Message-ID: <10917.c399872818@nixpkgs.nixlore.dev>
In-Reply-To: <10917@nixpkgs.nixlore.dev>
References: <10917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10917#issuecomment-399872818
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Profpatsch I just went through the manual and the options. There are plenty of `.package` options that are also undocumented. There could be a section in the manual about that feature and the idea of pinning stateful aplications.
This one can be cosed as-is.
