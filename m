From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/doc: bs=1000000 for dd args
Date: Fri, 18 Jan 2019 19:00:23 +0000
Message-ID: <54280.c455652077@nixpkgs.nixlore.dev>
In-Reply-To: <54280@nixpkgs.nixlore.dev>
References: <54280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54280#issuecomment-455652077
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Have you checked that this value works? I am not familiar with BSD, but I though that `rdisk` devices require proper alignment (usually divisibility by 4096 is enough).
