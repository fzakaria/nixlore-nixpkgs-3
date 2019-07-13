From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trivial-builders: support '/' in writeTextDir
Date: Sat, 13 Jul 2019 15:18:35 +0000
Message-ID: <64421.c511129886@nixpkgs.nixlore.dev>
In-Reply-To: <64421@nixpkgs.nixlore.dev>
References: <64421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64421#issuecomment-511129886
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh Good point, I've updated to include the real path, like in the `writeScriptBin` docs.
