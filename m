From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ms-python.python vscode extension fails with "... Couldn't find a valid ICU package ..."
Date: Fri, 24 Apr 2020 11:36:05 +0000
Message-ID: <73810.c618959132@nixpkgs.nixlore.dev>
In-Reply-To: <73810@nixpkgs.nixlore.dev>
References: <73810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73810#issuecomment-618959132
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi all -- I just created a PR that builds the Microsoft Python Language Server independently from VS Code. It should make it easier to use this language server with other editors and might help with the issue mentioned in this thread. Any testing or review would be appreciated. PR is here: https://github.com/NixOS/nixpkgs/pull/85930
