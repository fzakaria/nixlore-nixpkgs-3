From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Gnome 3.34
Date: Mon, 30 Sep 2019 13:52:48 +0000
Message-ID: <68608.c536570972@nixpkgs.nixlore.dev>
In-Reply-To: <68608@nixpkgs.nixlore.dev>
References: <68608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68608#issuecomment-536570972
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@hedning I believe @jtojnar raised some concerns in #nixos-dev yesterday.

The main one was
> * glib: Add various installed utilities’ paths to `gio-2.0.pc` (#1796) https://gist.github.com/jtojnar/9c008fa1da64f2fbfab9a42aa0f6e3c5

`gio-2.0.pc` has the [utilities](https://gist.github.com/worldofpeace/6d742389548afdd697ddb40e15482a67) in there and the paths are incorrect.
Really wishing it doesn't have to be a downstream patch for our outputs setups once again.
