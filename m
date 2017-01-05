From: "jokogr" <jokogr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zeal does not work
Date: Thu, 05 Jan 2017 23:06:46 +0000
Message-ID: <20368.c270784286@nixpkgs.nixlore.dev>
In-Reply-To: <20368@nixpkgs.nixlore.dev>
References: <20368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20368#issuecomment-270784286
X-GitHub-Login: jokogr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@flosse it seems to be working just fine here, maybe there is an issue with your Qt settings.

Before checking them, could you temporarily move your configuration, e.g. `mv ~/.config/Zeal{,.old}` and check if it works?
