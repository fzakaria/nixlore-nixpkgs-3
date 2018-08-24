From: "globin" <globin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bundlerApp: take buildInputs
Date: Fri, 24 Aug 2018 17:49:27 +0000
Message-ID: <45435.c415833037@nixpkgs.nixlore.dev>
In-Reply-To: <45435@nixpkgs.nixlore.dev>
References: <45435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45435#issuecomment-415833037
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also I don't think makeWrapper should be passed in as default? Especially since when specifying the parameter it wouldn't be merged with the default value.
