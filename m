From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pythonPackages.sepaxml: 2.0.0 -> 2.1.0
Date: Fri, 02 Aug 2019 21:13:44 +0000
Message-ID: <65750.c517846141@nixpkgs.nixlore.dev>
In-Reply-To: <65750@nixpkgs.nixlore.dev>
References: <65750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65750#issuecomment-517846141
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interesting, I wonder if this is from the macos environment being impure, so it's able to touch network and do the network calls. Because the logic seems sound. I'll change it, don't worry :)
