From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] go: remove ssl certs patches
Date: Sat, 20 Feb 2016 00:44:11 +0000
Message-ID: <13144.c186468597@nixpkgs.nixlore.dev>
In-Reply-To: <13144@nixpkgs.nixlore.dev>
References: <13144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13144#issuecomment-186468597
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also added a patch to take SSL_CERT_PATH into account. Still working on testing the change.
It should also be submitted upstream but their contribution requirements are not acceptable for me: https://golang.org/doc/contribute.html . I don't want to sign a legal document each time I want to contribute to a project.
