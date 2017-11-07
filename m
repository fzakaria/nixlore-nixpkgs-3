From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cmake: add manpage
Date: Tue, 07 Nov 2017 08:21:28 +0000
Message-ID: <31344.c342408334@nixpkgs.nixlore.dev>
In-Reply-To: <31344@nixpkgs.nixlore.dev>
References: <31344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31344#issuecomment-342408334
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

disabling it upstream implies that enabling it locally will trigger may local builds.
What makes darwin special ? it will also pull the python env for linux. 
Would disabling it for darwin be a satisfactory solution ?
