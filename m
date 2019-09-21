From: "d-goldin" <d-goldin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linux_5_2 and linux_5_3 not reproducible
Date: Sat, 21 Sep 2019 16:28:12 +0000
Message-ID: <69100.c533811240@nixpkgs.nixlore.dev>
In-Reply-To: <69100@nixpkgs.nixlore.dev>
References: <69100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/69100#issuecomment-533811240
X-GitHub-Login: d-goldin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I identified the exact source of nondeterminism. Currently trying out a small patch locally.
