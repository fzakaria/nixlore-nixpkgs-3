From: "tomberek" <tomberek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] netdata: 1.18.1 -> 1.19.0
Date: Sun, 08 Dec 2019 00:06:03 +0000
Message-ID: <75173.c562898155@nixpkgs.nixlore.dev>
In-Reply-To: <75173@nixpkgs.nixlore.dev>
References: <75173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75173#issuecomment-562898155
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Builds fine. Needs a few folders created for the default log,cache,lib to work. Even then there is an access permission problem when accessing the API/Web port. [NixOS]
