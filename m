From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-optimise.timer empty
Date: Tue, 18 Oct 2016 00:31:40 +0000
Message-ID: <19610.c254373697@nixpkgs.nixlore.dev>
In-Reply-To: <19610@nixpkgs.nixlore.dev>
References: <19610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19610#issuecomment-254373697
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's a bit surprising that `startAt = []` would result in an empty timer unit, I'd expect the backend to not generate anything in that case.
