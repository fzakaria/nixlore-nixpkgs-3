From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] qutebrowser: fix wrapper
Date: Wed, 02 Nov 2016 15:48:25 +0000
Message-ID: <20095.c257906107@nixpkgs.nixlore.dev>
In-Reply-To: <20095@nixpkgs.nixlore.dev>
References: <20095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20095#issuecomment-257906107
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interesting, I think I've added this line precisely because qutebrowser was calling itself (I'm not sure, however). Even more, I write this from qutebrowser started with exactly this wrapper.

Maybe there was some change in how wrappers work?
