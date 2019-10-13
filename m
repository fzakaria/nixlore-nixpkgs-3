From: "saschagrunert" <saschagrunert@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kubernetes: 1.15.4 -> 1.16.3
Date: Sun, 13 Oct 2019 18:49:57 +0000
Message-ID: <70905.c541446361@nixpkgs.nixlore.dev>
In-Reply-To: <70905@nixpkgs.nixlore.dev>
References: <70905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70905#issuecomment-541446361
X-GitHub-Login: saschagrunert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I only checked if the error message disappeared, since I was not sure how long the tests should run on my machine... It might be that we have to override the host names on the Kubelet and the proxy.
