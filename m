From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cassandra 3.11.3 -> 3.11.4
Date: Tue, 09 Apr 2019 02:02:14 +0000
Message-ID: <58025.c481072313@nixpkgs.nixlore.dev>
In-Reply-To: <58025@nixpkgs.nixlore.dev>
References: <58025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58025#issuecomment-481072313
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like you can't have a node as its own seed when it's listening on an interface instead of an IP.
At least the way it's done in the current test doesn't work and I can't figure out any other way.

I'll push a fix to my PR from yesterday that improves the config file: #59179
