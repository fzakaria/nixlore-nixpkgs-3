From: "laMudri" <laMudri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Agda rework
Date: Sat, 25 Apr 2020 08:19:25 +0000
Message-ID: <76653.c619341172@nixpkgs.nixlore.dev>
In-Reply-To: <76653@nixpkgs.nixlore.dev>
References: <76653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76653#issuecomment-619341172
X-GitHub-Login: laMudri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes; I think it's unusable without `--local-interfaces` at the moment. I think they're planning on releasing 2.6.1.1 to fix this issue, so the next release shouldn't be too far away, but our workaround for now can be `--local-interfaces`.
