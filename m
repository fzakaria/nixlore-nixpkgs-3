From: "Rakesh4G" <Rakesh4G@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pyproj1: Added support for version 1.9.6
Date: Thu, 06 Feb 2020 08:55:06 +0000
Message-ID: <78092.c582800000@nixpkgs.nixlore.dev>
In-Reply-To: <78092@nixpkgs.nixlore.dev>
References: <78092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78092#issuecomment-582800000
X-GitHub-Login: Rakesh4G
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> we cannot have different versions of the same package within the same package set, if it needs to be overriden, then please override it for the application. Look at aws-sam-cli for an example

Hi @jonringer 
I have updated mapproxy to override pyproj locally.
https://github.com/NixOS/nixpkgs/pull/68628
