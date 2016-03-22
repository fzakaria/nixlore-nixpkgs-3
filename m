From: "jgillich" <jgillich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildRustPackage does not execute unpackPhase
Date: Tue, 22 Mar 2016 12:13:54 +0000
Message-ID: <14076.c199784034@nixpkgs.nixlore.dev>
In-Reply-To: <14076@nixpkgs.nixlore.dev>
References: <14076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14076#issuecomment-199784034
X-GitHub-Login: jgillich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like we need to simply pass `unpackPhase` to `fetchcargo`, I'll try that soon.
