From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bazel: 0.27.0 -> 0.28.0
Date: Tue, 16 Jul 2019 12:32:45 +0000
Message-ID: <64633.c511796239@nixpkgs.nixlore.dev>
In-Reply-To: <64633@nixpkgs.nixlore.dev>
References: <64633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64633#issuecomment-511796239
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The ofborg darwin environment is a bit strange, it's not the same as a regular macOS nix installation, either with or without sandboxing enabled, or the hydra environment. I've hit issues with it before but I could never reproduce them, eventually I think we merged ignoring the ofborg results, and it worked fine on hydra.

@groodt do you remember something more about that?
