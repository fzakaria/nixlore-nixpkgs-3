From: "apeschar" <apeschar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elasticsearch: add 5.x package, service
Date: Wed, 17 May 2017 15:27:48 +0000
Message-ID: <25857.c302126936@nixpkgs.nixlore.dev>
In-Reply-To: <25857@nixpkgs.nixlore.dev>
References: <25857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25857#issuecomment-302126936
X-GitHub-Login: apeschar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Removing 1.x seems to break the elasticsearchPlugins build. This is a mess anyway, as some plugins in there are for 1.x, and some for 2.x, but they all use the 1.x code for building.

So I suggest doing this in a separate PR, and seeing if we can merge the ES 5 addition now.
