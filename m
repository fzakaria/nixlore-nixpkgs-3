From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.ms-vscode.cpptools: 0.20.1 -> 0.21.0
Date: Fri, 08 Feb 2019 21:58:16 +0000
Message-ID: <54751.c461961088@nixpkgs.nixlore.dev>
In-Reply-To: <54751@nixpkgs.nixlore.dev>
References: <54751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54751#issuecomment-461961088
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just checked the build log, I get it as well, however, `miDebuggerPath` seems to be patched up all nicely in `package.json` so that might just be a redundant piece of code?
