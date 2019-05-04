From: "jluttine" <jluttine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Gimp: Unable to locate theme engine in module_path: "adwaita",
Date: Sat, 04 May 2019 16:53:07 +0000
Message-ID: <60918.c489344209@nixpkgs.nixlore.dev>
In-Reply-To: <60918@nixpkgs.nixlore.dev>
References: <60918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60918#issuecomment-489344209
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jtojnar Thanks, that fixed the theme issue! So maybe that should be added as a propagated build input for gimp?

The interpreter warnings are still there. Should I open another issue for those?
