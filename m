From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/88] [WIP] NixOS integration of nixpart
Date: Sun, 15 Jan 2017 03:48:28 +0000
Message-ID: <21403.c272671630@nixpkgs.nixlore.dev>
In-Reply-To: <21403@nixpkgs.nixlore.dev>
References: <21403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21403#issuecomment-272671630
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Btw.: Right now I'm heading for a hybrid approach using UUIDs to store devspec info hash and if it is possible using other means like the mentioned suggestions. We can still bail out with an error in nixpart if there is no way to put information anywhere and suggest the user to use labels or rearrange the storage layout.
