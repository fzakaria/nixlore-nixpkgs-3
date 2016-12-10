From: "d-xo" <d-xo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vscode: 1.6.1 -> 1.7.2
Date: Sat, 10 Dec 2016 09:31:40 +0000
Message-ID: <21033.c266192290@nixpkgs.nixlore.dev>
In-Reply-To: <21033@nixpkgs.nixlore.dev>
References: <21033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21033#issuecomment-266192290
X-GitHub-Login: d-xo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ow :disappointed:

I'm sorry for that I don't have an osx system here to test with.

How come the CI passed if it fails for you?
I used `nix-hash --base32 --sha256 <tar_file>` to generate the hashes for 32bit linux and osx, was that wrong?

Should I just update the commit with the expected hash you got on osx?
