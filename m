From: "MarcWeber" <MarcWeber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vim_configurable: change source to mercurial and update to 7.3-999
Date: Mon, 27 May 2013 20:32:02 +0000
Message-ID: <563.c18513726@nixpkgs.nixlore.dev>
In-Reply-To: <563@nixpkgs.nixlore.dev>
References: <563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563#issuecomment-18513726
X-GitHub-Login: MarcWeber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@offlinehacker - usually you're right. Right now in 994 or such the new NFA regex engine has been introduced. But you can opt-out easily by :set regexpengine=1. Vim usually is very stable. Bram really takes care about this AFAIK. Because many updates happen, we could update Vim once a day at the moment.

Please have a look at that alternative commit #568 and comment on it
