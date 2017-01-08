From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/88] [WIP] NixOS integration of nixpart
Date: Sun, 08 Jan 2017 19:19:43 +0000
Message-ID: <21403.c271172338@nixpkgs.nixlore.dev>
In-Reply-To: <21403@nixpkgs.nixlore.dev>
References: <21403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21403#issuecomment-271172338
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

They're using a dummy disk UUID _before_ partitioning. However this only works if we only have _one_ OS and we would also need to pre-seed the devices. So unfortunately ignition is not deterministic in the way I've described.
