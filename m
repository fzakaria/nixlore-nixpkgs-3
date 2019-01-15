From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Geoclue2 downgrade
Date: Tue, 15 Jan 2019 21:51:54 +0000
Message-ID: <54005.r192882087@nixpkgs.nixlore.dev>
In-Reply-To: <54005@nixpkgs.nixlore.dev>
References: <54005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54005#pullrequestreview-192882087
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Seems sensible for 18.09 since we can't bump meson for the update, and I also don't have the time to deliver the nixos module that would allow a nice workaround for this issue.

Though having to downgrade to a release that is 9 months old now is unfortunate.

Reviewed-by: worldofpeace <worldofpeace@users.noreply.github.com>
