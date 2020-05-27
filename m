From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imag: init at 0.10.1
Date: Wed, 27 May 2020 16:23:26 +0000
Message-ID: <89016.c634779549@nixpkgs.nixlore.dev>
In-Reply-To: <89016@nixpkgs.nixlore.dev>
References: <89016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89016#issuecomment-634779549
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updated with the usage of installShellFiles (I didn't know about this hook, thanks!), and hopefully fixes the darwin build, which uses BSD-style `script` command.
