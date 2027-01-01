From: "taranarmo" <taranarmo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] julia: devendor network stack dependencies for 1.12+
Date: Fri, 01 Jan 2027 14:48:39 +0000
Message-ID: <577762.c8283558857@nixpkgs.nixlore.dev>
In-Reply-To: <577762@nixpkgs.nixlore.dev>
References: <577762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577762#issuecomment-8283558857
X-GitHub-Login: taranarmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@thomasjm @NickCao this is the follow up PR after vendored OpenSSL discussion, it requires proper testing (especially on Darwin, probably we should ask for a review from julia-bin maintainers, also the Darwin patch that is left might be dropped)
