From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Lv2libs
Date: Wed, 11 Jan 2017 08:20:16 +0000
Message-ID: <20037.c271806160@nixpkgs.nixlore.dev>
In-Reply-To: <20037@nixpkgs.nixlore.dev>
References: <20037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20037#issuecomment-271806160
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I didn't check the individual commits and thus missed 5abcc7d
Mass replacing changes in a single commit is something to avoid, because it makes cherry-picking a lot more difficult. Furthermore, it touches more packages than were mentioned in the commit message. E.g., `ingen` did not evaluate anymore.
