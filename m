From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [19.09] nixos/libinput: apply options to all device types
Date: Thu, 05 Dec 2019 00:05:36 +0000
Message-ID: <73785.c561902865@nixpkgs.nixlore.dev>
In-Reply-To: <73785@nixpkgs.nixlore.dev>
References: <73785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73785#issuecomment-561902865
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just to leave it here since this change surprised me. I was actually reliant of the fact that those options are only applied to a touchpad, since I want to enable natural scrolling in my touchpad, however not in my mouse. It was really difficult to understand what was happening.

While it maybe just me, maybe there is more people that had this same issue.
