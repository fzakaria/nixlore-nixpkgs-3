From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] remove old gradle versions
Date: Fri, 10 Jan 2020 05:38:53 +0000
Message-ID: <77417.c572882208@nixpkgs.nixlore.dev>
In-Reply-To: <77417@nixpkgs.nixlore.dev>
References: <77417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77417#issuecomment-572882208
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Nice cleanup,  from me. Although upstream jd-gui uses the wrapper, so we'll have to adjust manually occasionally I suppose, but can't be helped.

Actually that is also fixed in #77422, but that is a bigger story with some todos left
(gradle2nix solves this by packaging the exact gradle version which would be downloaded by the wrapper on the fly and saving it's version and hash in the gradle-env.json file)
