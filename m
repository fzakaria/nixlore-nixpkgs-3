From: "globin" <globin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gitlab: Store secrets in files rather than the store
Date: Sat, 03 Nov 2018 16:18:21 +0000
Message-ID: <31358.c435600354@nixpkgs.nixlore.dev>
In-Reply-To: <31358@nixpkgs.nixlore.dev>
References: <31358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31358#issuecomment-435600354
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could you make this work with either a file or the previous in-store-secrets to not break gitlab for anyone currently using it?
