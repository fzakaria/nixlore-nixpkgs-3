From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ruby: export generic builder
Date: Thu, 21 Mar 2019 00:17:32 +0000
Message-ID: <55636.c475076309@nixpkgs.nixlore.dev>
In-Reply-To: <55636@nixpkgs.nixlore.dev>
References: <55636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55636#issuecomment-475076309
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It translates down to rubyVersion, but I myself as a user would like to use
> the same format as in `.ruby-version` — that's why. :)

Hmm. I'm not sure it's worth it. It makes the code really quite
difficult to follow. Maybe if you could pull it out into some other
function or something we could have the best of both worlds. I do
appreciate the idea of having it be the same as .ruby-version.
