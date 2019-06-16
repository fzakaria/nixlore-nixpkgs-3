From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.vsts: init at 0.1.25
Date: Sun, 16 Jun 2019 17:03:36 +0000
Message-ID: <63184.c502468922@nixpkgs.nixlore.dev>
In-Reply-To: <63184@nixpkgs.nixlore.dev>
References: <63184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63184#issuecomment-502468922
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

it does because other packages use this specific version (specifically the `azure-cli` package). The changes include the namespace change of `import vsts` -> `import azure.devops` and they use different versions of the azure devops API (not sure what changes this means for the python bindings).
