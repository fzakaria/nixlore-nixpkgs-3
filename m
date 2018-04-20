From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mxnet lies about its version
Date: Fri, 20 Apr 2018 12:23:09 +0000
Message-ID: <39235.c383078918@nixpkgs.nixlore.dev>
In-Reply-To: <39235@nixpkgs.nixlore.dev>
References: <39235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39235#issuecomment-383078918
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixing the hash breaks the build, but it looks like adding perl the buildInputs is sufficient to fix it again.
