From: "obadz" <obadz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] LightDM: Set default user session when possible.
Date: Sun, 04 Mar 2018 18:28:15 +0000
Message-ID: <36300.c370251565@nixpkgs.nixlore.dev>
In-Reply-To: <36300@nixpkgs.nixlore.dev>
References: <36300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36300#issuecomment-370251565
X-GitHub-Login: obadz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could you explain what behavior you expected prior to this patch and how it changed afterward?

I made some changes a while back so that lighdm remembers each users's sessions (cf94cdb59bf). Doesn't that fill the need of what you're trying to do?
