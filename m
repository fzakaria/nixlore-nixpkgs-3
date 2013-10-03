From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add libbitcoin 1.0.10
Date: Thu, 03 Oct 2013 16:14:17 +0000
Message-ID: <964.c25634465@nixpkgs.nixlore.dev>
In-Reply-To: <964@nixpkgs.nixlore.dev>
References: <964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/964#issuecomment-25634465
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok it seems to work fine, it's just a bit slow, still the best bitcoin lib that you can use in python language(throught C module). It does not include some libs(like curl) in pkg-config(.pc) and i don't know how to fix this(now you have to add those in your environment, i have tried propagatedBuildInputs, no success). I would be very happy if anybody has any knowledge how to fix that?
