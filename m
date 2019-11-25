From: "d-goldin" <d-goldin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `documentation.nixos.includeAllModules = true` breaks local module building
Date: Mon, 25 Nov 2019 12:31:41 +0000
Message-ID: <73743.c558135049@nixpkgs.nixlore.dev>
In-Reply-To: <73743@nixpkgs.nixlore.dev>
References: <73743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73743#issuecomment-558135049
X-GitHub-Login: d-goldin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, I see. That's rather working as intended, also see [19.09 release notes](https://nixos.org/nixos/manual/release-notes.html#sec-release-19.09-notable-changes) for a short note about this option. Since this file seems to be under your control it's probably best to just fix it up.
