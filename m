From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add python hook to enforce PEP420 namespace
Date: Wed, 18 Mar 2020 18:40:12 +0000
Message-ID: <82756.c600797337@nixpkgs.nixlore.dev>
In-Reply-To: <82756@nixpkgs.nixlore.dev>
References: <82756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/82756#issuecomment-600797337
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh do you mind looking over the PR? I think it looks good, but i could remove the `dontUsePythonNamespaces` switch, since it won't run unless your opt-in to it with declaring a `pythonNamespaces` attr. But I put it in there, to follow the convention used by other hooks
