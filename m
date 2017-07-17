From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchnixpkgs: init
Date: Mon, 17 Jul 2017 11:28:14 +0000
Message-ID: <26802.c315729977@nixpkgs.nixlore.dev>
In-Reply-To: <26802@nixpkgs.nixlore.dev>
References: <26802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26802#issuecomment-315729977
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

:-1: on ad hoc fetch functions like this. See my recent comment <https://github.com/NixOS/nixpkgs/pull/27327#issuecomment-314797154> on `fetchFromGitHub`. It's also questionable whether we want to promote the use of IFD. And given that `fetchTarball` supports a similar use case, this function adds technical debt that we'll end up having to support forever.
