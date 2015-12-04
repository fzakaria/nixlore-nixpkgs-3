From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pure setuid-wrappers in nix store
Date: Fri, 04 Dec 2015 10:50:26 +0000
Message-ID: <11435.c161936036@nixpkgs.nixlore.dev>
In-Reply-To: <11435@nixpkgs.nixlore.dev>
References: <11435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11435#issuecomment-161936036
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, running the wrapper as a _non-root_ makes this impossible. (Assuming the host system is sane; think of what you could do.)
