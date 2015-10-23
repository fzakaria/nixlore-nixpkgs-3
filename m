From: "fuzzy-id" <fuzzy-id@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Pidgin: Voice and video not working
Date: Fri, 23 Oct 2015 12:39:31 +0000
Message-ID: <10556.c150560302@nixpkgs.nixlore.dev>
In-Reply-To: <10556@nixpkgs.nixlore.dev>
References: <10556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10556#issuecomment-150560302
X-GitHub-Login: fuzzy-id
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See #10559 on how to resolve this issue by setting `GST_PLUGIN_PATH`. I'd recommend to document this in the wiki as a first fix.
