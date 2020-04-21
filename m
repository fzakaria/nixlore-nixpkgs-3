From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elmPackages: Refactor `lib` and expression for related packages
Date: Tue, 21 Apr 2020 12:57:02 +0000
Message-ID: <85324.c617162158@nixpkgs.nixlore.dev>
In-Reply-To: <85324@nixpkgs.nixlore.dev>
References: <85324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85324#issuecomment-617162158
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems like it wants to run `GetStdoutQuiet(['xcodebuild', '-version']).splitlines()`
