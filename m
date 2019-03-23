From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP: wrapPython: only inject Python code, don't wrap with makeWrapper
Date: Sat, 23 Mar 2019 15:39:35 +0000
Message-ID: <58174.c475879632@nixpkgs.nixlore.dev>
In-Reply-To: <58174@nixpkgs.nixlore.dev>
References: <58174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58174#issuecomment-475879632
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

About PYTHONNOUSERSITE, https://github.com/NixOS/nixpkgs/pull/51641. I suggest making `-s` optional. In case `makeWrapperArgs` is not empty, create a wrapper, otherwise, don't. Maybe in time we can deprecate it. With these changes done we can create a job and test it.
