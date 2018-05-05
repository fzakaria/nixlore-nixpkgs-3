From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add xfconf runtime dependency to xfce apps
Date: Sat, 05 May 2018 14:12:12 +0000
Message-ID: <39997.c386808451@nixpkgs.nixlore.dev>
In-Reply-To: <39997@nixpkgs.nixlore.dev>
References: <39997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39997#issuecomment-386808451
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think every Xfce application would need this. I am not actually sure why adding `dconf` to `systemPackages` works – does not it require `ca.desrt.dconf` service? I assume it is the same for `xfconf`.

cc @yegortimoshenko
