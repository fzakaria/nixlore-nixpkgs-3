From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [19.09] vimPlugins.vimelette: init at 2019-05-02
Date: Fri, 15 Nov 2019 03:21:42 +0000
Message-ID: <73273.c554194085@nixpkgs.nixlore.dev>
In-Reply-To: <73273@nixpkgs.nixlore.dev>
References: <73273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73273#issuecomment-554194085
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

agreed, and I'm not sure who's driving the darwin channels, but I would like to know their intent with using the darwin variant channels. Only benefit i could see is that it would clear out a lot of non-darwin noise when looking through hydra jobsets, but I think that should be a feature on hydra to sort by targeted architecture
