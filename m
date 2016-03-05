From: "adevore" <adevore@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wiki: Docker
Date: Sat, 05 Mar 2016 19:49:44 +0000
Message-ID: <13207.c192719597@nixpkgs.nixlore.dev>
In-Reply-To: <13207@nixpkgs.nixlore.dev>
References: <13207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13207#issuecomment-192719597
X-GitHub-Login: adevore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that the "Docker on NixOS" section should use users.extraUsers.<user>.extraGroups, not gpasswd.
