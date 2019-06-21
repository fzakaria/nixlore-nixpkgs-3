From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yj: init at 4.0.0
Date: Fri, 21 Jun 2019 19:21:36 +0000
Message-ID: <63621.r252992605@nixpkgs.nixlore.dev>
In-Reply-To: <63621@nixpkgs.nixlore.dev>
References: <63621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63621#pullrequestreview-252992605
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Looks like upstream uses go modules. Can you use [`buildGoModule`](https://nixos.org/nixpkgs/manual/#ssec-go-modules)?
