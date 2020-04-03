From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packaging request: Salus
Date: Fri, 03 Apr 2020 20:13:27 +0000
Message-ID: <84132.c608637035@nixpkgs.nixlore.dev>
In-Reply-To: <84132@nixpkgs.nixlore.dev>
References: <84132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/84132#issuecomment-608637035
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wamserma the reason we need this packaged up is that we want to run it on our CI which itself is running on Kubernetes and we want to avoid spawning a container from within another container. I hope that clarifies our use case for it.
