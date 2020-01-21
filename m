From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pyproj1: Added support for version 1.9.6
Date: Tue, 21 Jan 2020 20:18:57 +0000
Message-ID: <78092.r346164035@nixpkgs.nixlore.dev>
In-Reply-To: <78092@nixpkgs.nixlore.dev>
References: <78092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78092#pullrequestreview-346164035
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

we cannot have different versions of the same package within the same package set, if it needs to be overriden, then please override it for the application. Look at aws-sam-cli for an example
