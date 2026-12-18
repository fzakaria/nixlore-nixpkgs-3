From: "jlamur" <jlamur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] calamares-nixos-extensions: do not require internet
Date: Fri, 18 Dec 2026 14:00:27 +0000
Message-ID: <604217.c7842578196@nixpkgs.nixlore.dev>
In-Reply-To: <604217@nixpkgs.nixlore.dev>
References: <604217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604217#issuecomment-7842578196
X-GitHub-Login: jlamur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261218140027.Fd9gzupP3YVUt2-kTQnUuoeaVhowdBpBMqN0hN-32AU@z>

Do you think it is wiser to make this check not required instead of this PR then? Or maybe to both remove this URL and make the check not required?

IMHO, it's okay to leave the internet check required if it checks only cache.nixos.org, because in most (all?) cases, the installer will need to download things from the cache.

Let me know what you prefer.
