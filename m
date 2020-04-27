From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: package and deps available as a substitutes can't be built from source
Date: Mon, 27 Apr 2020 20:23:18 +0000
Message-ID: <51745.c620213410@nixpkgs.nixlore.dev>
In-Reply-To: <51745@nixpkgs.nixlore.dev>
References: <51745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51745#issuecomment-620213410
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think that there is an effort trying to make everything build with sandboxing disabled -- sandboxing is also designed to give less opportunity for the software to be impure, and patching everything to respect purity without sandboxing would be too impractical even for nixpkgs.

Closing as a consequence, feel free to tell me if there's something actionable I've missed :)
