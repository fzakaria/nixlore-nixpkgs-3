From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vimPlugins: Init various coc extension plugins
Date: Mon, 08 Jul 2019 02:46:23 +0000
Message-ID: <64426.c509059900@nixpkgs.nixlore.dev>
In-Reply-To: <64426@nixpkgs.nixlore.dev>
References: <64426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64426#issuecomment-509059900
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i suspect some of these plugins may need override, like coc-denite may need denite as a dependency, coc-tabnine requiring tabnine, coc-vimtex requiring vimtex etc. 
For instance, I wonder if you could make coc-python work ?
Also you've mixed in vimoutliner and a.vim and some unrelated update in a single commit. It may be wiser to split this into several PRs so that one reviewer can really test the PR.

e.g.: coc-imselect should be darwin only etc
