From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "unixtools: link instead of copying"
Date: Tue, 17 Jul 2018 17:51:01 +0000
Message-ID: <43683.c405669256@nixpkgs.nixlore.dev>
In-Reply-To: <43683@nixpkgs.nixlore.dev>
References: <43683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43683#issuecomment-405669256
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah this is definitely fine if it fixes something that is broken. ```preferLocalBuild``` can maybe? be left in though (not sure what the advantages/disadvantages are of this).
