From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spectral: v2019-03-03 -> v2019-08-15
Date: Sat, 27 Jul 2019 15:21:58 +0000
Message-ID: <65354.c515691951@nixpkgs.nixlore.dev>
In-Reply-To: <65354@nixpkgs.nixlore.dev>
References: <65354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65354#issuecomment-515691951
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> do you know what's happening here?

There is likely something incompatible installed in your user or system environment. What is `QT_PLUGIN_PATH` set to in your shell, and what are the contents of all the directories listed there?
