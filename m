From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Handling hunter package manager
Date: Fri, 14 Jul 2023 21:46:39 +0000
Message-ID: <27431.c1636476632@nixpkgs.nixlore.dev>
In-Reply-To: <27431@nixpkgs.nixlore.dev>
References: <27431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27431#issuecomment-1636476632
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

At some point ethminer added a flag to disable hunter https://github.com/ethereum-mining/ethminer/blob/master/docs/BUILD.md#disable-hunter
all projects which use hunter should probably add that, unless hunter has added a flag or something to use system dependencies, otherwise projects using hunter can't be packaged without a FOD.
