From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cri-o: 1.17.3 -> 1.18.0
Date: Fri, 24 Apr 2020 07:35:15 +0000
Message-ID: <85869.c618854888@nixpkgs.nixlore.dev>
In-Reply-To: <85869@nixpkgs.nixlore.dev>
References: <85869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85869#issuecomment-618854888
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think `buildGoModule` is needed as the go deps are already vendored?
