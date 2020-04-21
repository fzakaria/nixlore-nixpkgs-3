From: "marcus233" <marcus233@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ms-python.python vscode extension fails with "... Couldn't find a valid ICU package ..."
Date: Tue, 21 Apr 2020 16:30:01 +0000
Message-ID: <73810.c617269739@nixpkgs.nixlore.dev>
In-Reply-To: <73810@nixpkgs.nixlore.dev>
References: <73810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73810#issuecomment-617269739
X-GitHub-Login: marcus233
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also interested in this as nvim-lsp uses the dotnet version of microsoft's python language server, and if I should separately package the server

I'd be interested in a separate server package. Emacs can also use mspyls (and is my preference because it's faster and supports 3.8. palantir's pyls does not.)
