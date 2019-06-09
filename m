From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "alsaLib: 1.1.8 -> 1.1.9"
Date: Sun, 09 Jun 2019 15:59:56 +0000
Message-ID: <62895.c500224329@nixpkgs.nixlore.dev>
In-Reply-To: <62895@nixpkgs.nixlore.dev>
References: <62895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62895#issuecomment-500224329
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Verified that @aristidb's fix wasn't on unstable yet. Reverted this and pushed to master to not cause any more unnecessary rebuilds.
