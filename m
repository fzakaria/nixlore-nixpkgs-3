From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] Add eclipse plugins
Date: Thu, 30 Jul 2015 16:57:10 +0000
Message-ID: <9020.c126401339@nixpkgs.nixlore.dev>
In-Reply-To: <9020@nixpkgs.nixlore.dev>
References: <9020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9020#issuecomment-126401339
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How about exposing buildEclipsePlugin and buildEclipseUpdateSite to end-users? (Maybe under pkgs.eclipses.plugins.*?) That would make it easy to use out-of-tree plugins.
