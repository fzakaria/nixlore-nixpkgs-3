From: "jfrankenau" <jfrankenau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ttf_envy_code_r: init at preview7
Date: Fri, 07 Jul 2017 12:02:14 +0000
Message-ID: <27165.c313663009@nixpkgs.nixlore.dev>
In-Reply-To: <27165@nixpkgs.nixlore.dev>
References: <27165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27165#issuecomment-313663009
X-GitHub-Login: jfrankenau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wheatdog, if you squash those two commits, the PR will be ready to be merged.

However, I am not sure if the license allows redistributing this font, as Hydra will inevitably package it and provide a binary package. Or is there a way to deactivate it for this one package? Maybe by setting `preferLocalBuild`?
