From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] experimental/multiple-mysqld-instances
Date: Sat, 03 Jan 2015 13:34:38 +0000
Message-ID: <5542.c68595100@nixpkgs.nixlore.dev>
In-Reply-To: <5542@nixpkgs.nixlore.dev>
References: <5542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5542#issuecomment-68595100
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jagajaga because one doesn't always need a container? I'm also interested in multiple services on the same machine without using containers. Containers are probably a good solution for distros like debian, but in nixos we have the possibility to run multiple services, and that's sometimes better in certain setups.
