From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/haproxy: remove broken default 'config'
Date: Thu, 26 Feb 2015 17:02:21 +0000
Message-ID: <6512.c76218125@nixpkgs.nixlore.dev>
In-Reply-To: <6512@nixpkgs.nixlore.dev>
References: <6512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6512#issuecomment-76218125
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah. But wouldn't the user option override the default options from the module, instead of merge? (Well, unless the user reduces the priority of their setting to that of the option default... something which I think is quite uncommon.)
