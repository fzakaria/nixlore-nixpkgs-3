From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/geoclue2: add network-online.target as wanted by geoclue2
Date: Fri, 01 May 2020 15:31:28 +0000
Message-ID: <86437.c622435297@nixpkgs.nixlore.dev>
In-Reply-To: <86437@nixpkgs.nixlore.dev>
References: <86437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86437#issuecomment-622435297
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@matthewbauer does geoclue2 fail on startup if network access isn't available, or is it just a service binding on a socket that will eventually try to connect to the internet to determine the location of the machine, e.g. if I press the "locate me" button in Firefox?
