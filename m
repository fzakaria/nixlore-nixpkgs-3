From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Undeprecate networking.useDHCP
Date: Sun, 15 Dec 2019 18:47:13 +0000
Message-ID: <75515.c565835808@nixpkgs.nixlore.dev>
In-Reply-To: <75515@nixpkgs.nixlore.dev>
References: <75515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75515#issuecomment-565835808
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How is the live CD going to be configured without a global `networking.useDHCP`? One cannot know the names of the network interfaces beforehand, so there must be some wildcard/global match in NixOS _somewhere_. If the live CD can be made to work with networkd (I guess that's the plan), surely we can make the installed NixOS too?
