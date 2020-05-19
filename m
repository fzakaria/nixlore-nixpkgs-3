From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] podman: don't build "podman-remote"
Date: Tue, 19 May 2020 00:59:40 +0000
Message-ID: <88104.c630513091@nixpkgs.nixlore.dev>
In-Reply-To: <88104@nixpkgs.nixlore.dev>
References: <88104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88104#issuecomment-630513091
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why don't we install `podman-remote` instead of not building it?

I don't know. My only intent with this PR is to remove the unnecessary build. 

I'm not sure if just installing `podman-remote` works or if it requires anything else.
