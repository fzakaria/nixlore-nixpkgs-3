From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can we get rid of qt4?
Date: Sun, 16 Sep 2018 02:45:30 +0000
Message-ID: <46719.c421677318@nixpkgs.nixlore.dev>
In-Reply-To: <46719@nixpkgs.nixlore.dev>
References: <46719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46719#issuecomment-421677318
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd prefer to keep such core libraries as long as they are needed by the users of Nixpkgs and maintainable, and this means limiting Qt 4 platforms to Linux (unless somebody wants to update it for macOS).

> It randomly fails with parallel building enabled.

Could you report this with an error message? AFAIK qt48 has no issues with parallel building.
