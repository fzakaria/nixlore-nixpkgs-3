From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/icingaweb2: Fix php extensions package
Date: Sat, 09 May 2020 21:00:59 +0000
Message-ID: <86945.c626234769@nixpkgs.nixlore.dev>
In-Reply-To: <86945@nixpkgs.nixlore.dev>
References: <86945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86945#issuecomment-626234769
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@talyz Using php.extensions instead of phpExtensions is not really obvious. Wouldn't `lib.warn` help in that case?
