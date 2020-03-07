From: "probonopd" <probonopd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] appimage-run: unify appimageTools and appimage-run
Date: Sat, 07 Mar 2020 19:53:08 +0000
Message-ID: <81833.c596131683@nixpkgs.nixlore.dev>
In-Reply-To: <81833@nixpkgs.nixlore.dev>
References: <81833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81833#issuecomment-596131683
X-GitHub-Login: probonopd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just for the avoidance of doubt, the payload applications inside different AppImages may require the `AppRun` scripts do do various things, such as setting certain environment variables, in order for them to work. So I don't think there is a "one size fits all" solution to run all the payload applications in all the AppImages out there while ignoring their `AppRun` scripts.
