From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] common update script (do not merge, PR opened for comments)
Date: Thu, 01 Dec 2016 19:47:15 +0000
Message-ID: <20844.c264274385@nixpkgs.nixlore.dev>
In-Reply-To: <20844@nixpkgs.nixlore.dev>
References: <20844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20844#issuecomment-264274385
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do you want to call this `passthru.updateScript` or `meta.updateScript`? It *is* package metadata, after all.
