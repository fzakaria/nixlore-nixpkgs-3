From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gitit: Remove staticDir and templatesDir
Date: Sun, 20 Sep 2015 17:17:42 +0000
Message-ID: <9962.c141811871@nixpkgs.nixlore.dev>
In-Reply-To: <9962@nixpkgs.nixlore.dev>
References: <9962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9962#issuecomment-141811871
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edwtjo Sorry I do not understand your comment. Shall I set these options to `null` by default?

What's funny: As far as I can see, the path for the static and template dir is hard coded to the store itself in the service definition. And there is no way to override a service, is there? So this package is rather useless as-is.
