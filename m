From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnome3 loses contents of "default" profile
Date: Fri, 12 Oct 2018 14:48:38 +0000
Message-ID: <48255.c429351718@nixpkgs.nixlore.dev>
In-Reply-To: <48255@nixpkgs.nixlore.dev>
References: <48255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/48255#issuecomment-429351718
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would say that has something to do with the way environment variables are set. I think I experience the same issue after restarting `display-manager.service`. 

cc @hedning, @oxij who touched that code in https://github.com/NixOS/nixpkgs/pull/45784
