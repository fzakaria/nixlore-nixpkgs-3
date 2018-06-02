From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kubernetes default "admin" user isn't authorized to do anything useful
Date: Sat, 02 Jun 2018 10:53:03 +0000
Message-ID: <40560.c394078135@nixpkgs.nixlore.dev>
In-Reply-To: <40560@nixpkgs.nixlore.dev>
References: <40560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40560#issuecomment-394078135
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe this is related, but last time I tried setting up K8s,   the `kube-dns` service wouldn't come up as it couldn't connect to the `apiserver`. I feel it was maybe some permission problem as well
