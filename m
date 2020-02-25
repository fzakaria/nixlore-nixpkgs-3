From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ms-python.python vscode extension fails with "... Couldn't find a valid ICU package ..."
Date: Tue, 25 Feb 2020 19:03:03 +0000
Message-ID: <73810.c591014629@nixpkgs.nixlore.dev>
In-Reply-To: <73810@nixpkgs.nixlore.dev>
References: <73810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73810#issuecomment-591014629
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ran into a similar issue with dotnet-sdk. There's likely an executable or shared library that doesn't have it's rpath set correctly.
