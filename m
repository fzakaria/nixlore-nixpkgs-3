From: "joelmo" <joelmo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pythonPackages.rpy2 doesn't install correctly
Date: Fri, 24 Jun 2016 23:59:20 +0000
Message-ID: <16485.c228492423@nixpkgs.nixlore.dev>
In-Reply-To: <16485@nixpkgs.nixlore.dev>
References: <16485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16485#issuecomment-228492423
X-GitHub-Login: joelmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Which package are you building that pulls in this. I am not using this package right now. I think R could maybe be better as a dynamic dependency. There seems to be difference in python 2 and 3. Maybe py3 doesn't propagate readline.
