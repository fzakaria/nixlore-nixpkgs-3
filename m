From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] Add eclipse plugins
Date: Fri, 31 Jul 2015 18:00:31 +0000
Message-ID: <9020.c126772053@nixpkgs.nixlore.dev>
In-Reply-To: <9020@nixpkgs.nixlore.dev>
References: <9020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9020#issuecomment-126772053
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Suggestion: make "meta" optional (for example, "meta ? {}") in buildEclipsePlugin and buildEclipseUpdateSite. This is mostly a convenience for out-of-tree plugins.
