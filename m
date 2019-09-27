From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/pantheon: use Pantheon's greeter
Date: Fri, 27 Sep 2019 18:27:03 +0000
Message-ID: <68729.c536049370@nixpkgs.nixlore.dev>
In-Reply-To: <68729@nixpkgs.nixlore.dev>
References: <68729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68729#issuecomment-536049370
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's a difficult situation because I had to change the global environment in a substantial way for this to work properly https://github.com/NixOS/nixpkgs/pull/68492.

That particular change isn't safe for a backport. I could adapt this change so we can have it in 19.09.
It's something I will consider as I don't want to sacrifice user experience.
