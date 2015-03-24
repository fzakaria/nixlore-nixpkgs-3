From: "adnelson" <adnelson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `buildPythonPackage` does not seem to propagate inputs passed via directory
Date: Tue, 24 Mar 2015 15:41:43 +0000
Message-ID: <6955.c85567133@nixpkgs.nixlore.dev>
In-Reply-To: <6955@nixpkgs.nixlore.dev>
References: <6955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6955#issuecomment-85567133
X-GitHub-Login: adnelson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lethalman I'm certain that I'm misunderstanding nix-shell (hopefully I'll learn that better soon), but even considering that, why then am I able to do import `foo` when I run `nix-shell` in my earlier example?
