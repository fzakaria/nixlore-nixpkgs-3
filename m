From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: virt-manager cannot save settings anymore
Date: Wed, 30 Apr 2014 14:52:16 +0000
Message-ID: <2448.c41805864@nixpkgs.nixlore.dev>
In-Reply-To: <2448@nixpkgs.nixlore.dev>
References: <2448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2448#issuecomment-41805864
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@shlevy Maybe the reporter changed desktop environment. Or recent virt-manager started using dconf. Not sure about adding a propagatedUserEnvPkgs = [ gnome3.dconf ].
