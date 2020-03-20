From: "laMudri" <laMudri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Agda rework
Date: Fri, 20 Mar 2020 17:04:17 +0000
Message-ID: <76653.c601810098@nixpkgs.nixlore.dev>
In-Reply-To: <76653@nixpkgs.nixlore.dev>
References: <76653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76653#issuecomment-601810098
X-GitHub-Login: laMudri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Over the last couple of days, I've been trying this with Agda 2.6.1. It seems that it'll basically work, but be warned that `Agda-2.6.1` is slightly broken. See https://github.com/agda/agda/issues/4526. It shouldn't affect the main parts of this PR, but it's something to be aware of more generally for the new Agda version.
