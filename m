From: "davidtwco" <davidtwco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cc-wrapper: expose cc-wrapper script
Date: Fri, 02 Aug 2019 21:45:44 +0000
Message-ID: <65813.c517853304@nixpkgs.nixlore.dev>
In-Reply-To: <65813@nixpkgs.nixlore.dev>
References: <65813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65813#issuecomment-517853304
X-GitHub-Login: davidtwco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > distributed as a binary with a different name
> 
> Have you considered renaming the binary?

I did, but other tooling (such as the CMake for using this compiler) expects it to have the original name, so when I tried to do this it complicated things pretty significantly.
