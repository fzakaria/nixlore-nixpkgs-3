From: "msteen" <msteen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Visual Studio Code Live Share does not function (missing libstdc++)
Date: Wed, 04 Mar 2020 23:17:43 +0000
Message-ID: <41189.c594924363@nixpkgs.nixlore.dev>
In-Reply-To: <41189@nixpkgs.nixlore.dev>
References: <41189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41189#issuecomment-594924363
X-GitHub-Login: msteen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@phryneas I updated the project to also support home manager and added the `extensionsDir` option again after looking at your fork (I thought that option did not really had a reason to exist, but was not aware of `~/.vscode-oss` being used by the OSS fork). I don't use home manager myself, so could you report whether it works for you?
