From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wireguard: 1.0.20200401 -> 1.0.20200413
Date: Sun, 26 Apr 2020 11:53:19 +0000
Message-ID: <85984.c619537312@nixpkgs.nixlore.dev>
In-Reply-To: <85984@nixpkgs.nixlore.dev>
References: <85984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85984#issuecomment-619537312
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backported as 24cf10d08084f5e314bdc23a07bab3c8ed3eb583, a49a2fb8c10c7219a9bdff9801bf09bb168905c6 (only two commits since I squashed the two `passthru.tests` changes together and removed the `wg-quick` test since it's not available on 20.03).
