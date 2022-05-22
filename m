From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Should Lektor be packaged as Python application?
Date: Sun, 22 May 2022 20:42:15 +0000
Message-ID: <55820.c1133973734@nixpkgs.nixlore.dev>
In-Reply-To: <55820@nixpkgs.nixlore.dev>
References: <55820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55820#issuecomment-1133973734
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Lektor should also not offer the option to install packages using pip (when installed through Nixpkgs) and its dependency on pip should be removed: https://github.com/lektor/lektor/blob/2fb9b252c579193843f5d9e31339474f16e1075f/lektor/packages.py#L86-L91
