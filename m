From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildEnv: respect user-chosen output even with extraOutputsToInstall
Date: Mon, 30 May 2016 20:35:06 +0000
Message-ID: <15816.c222551544@nixpkgs.nixlore.dev>
In-Reply-To: <15816@nixpkgs.nixlore.dev>
References: <15816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15816#issuecomment-222551544
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, indeed. Maybe this should be rather documented with some workaround... maybe `toString` would help. I'll test later.
