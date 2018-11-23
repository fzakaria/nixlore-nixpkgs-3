From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] wpscan: init at 3.4.0
Date: Fri, 23 Nov 2018 23:00:32 +0000
Message-ID: <50958.r178032070@nixpkgs.nixlore.dev>
In-Reply-To: <50958@nixpkgs.nixlore.dev>
References: <50958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50958#pullrequestreview-178032070
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Looking at https://github.com/wpscanteam/wpscan#prerequisites the executable needs to be wrapped with curl.

Something like the snippet in https://github.com/NixOS/nixpkgs/pull/45435 should be sufficient.
