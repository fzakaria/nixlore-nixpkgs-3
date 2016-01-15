From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs.boost: 1.59 -> 1.60
Date: Fri, 15 Jan 2016 09:55:38 +0000
Message-ID: <11878.c171916832@nixpkgs.nixlore.dev>
In-Reply-To: <11878@nixpkgs.nixlore.dev>
References: <11878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11878#issuecomment-171916832
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The "new failing jobs" tab shows failures in evaluation _x_ that are new relative to evaluation _x-1_. So that tab won't show any failures related to the Boost update. Failures caused by the Boost update are visible only when you compare the state of the jobset to a another jobset that doesn't have the update, i.e. _trunk_. See https://github.com/NixOS/nixpkgs/pull/11878#issuecomment-167757536.
