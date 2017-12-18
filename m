From: "NeQuissimus" <NeQuissimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubectl: init at v1.8.1
Date: Mon, 18 Dec 2017 19:53:29 +0000
Message-ID: <30450.c352539530@nixpkgs.nixlore.dev>
In-Reply-To: <30450@nixpkgs.nixlore.dev>
References: <30450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30450#issuecomment-352539530
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ping :) I'd love to see `kubectl` as a separate output that I can pull in without the rest of k8s... Any takers? :D

Although... Maybe we should keep `kubectl` separate altogether because it will be much easier to update. It seems the full k8s is complex to update, `kubectl` is a fairly simple binary...

I can't decide which I like better :D
