From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deja-dup:add dconf dependency
Date: Tue, 10 Oct 2017 17:30:59 +0000
Message-ID: <30271.c335548986@nixpkgs.nixlore.dev>
In-Reply-To: <30271@nixpkgs.nixlore.dev>
References: <30271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30271#issuecomment-335548986
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interesting, KDE does not have any settings daemon. We would have to propagate dconf from all GTK applications. Or better yet, keyfile gsettings backend should be used instead. Not sure how to do that though. Edit: there is `GSETTINGS_BACKEND` environment variable.
