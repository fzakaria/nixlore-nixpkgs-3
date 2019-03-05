From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos: doc: include all modules in manual generation
Date: Tue, 05 Mar 2019 09:43:27 +0000
Message-ID: <56020.c469611745@nixpkgs.nixlore.dev>
In-Reply-To: <56020@nixpkgs.nixlore.dev>
References: <56020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56020#issuecomment-469611745
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see, I agree that if this uncovers bugs in third-party things then we should wait with setting it to `true` by default.

Rebased onto master, changed the default and documentation. This now adds release notes to 19.09. It's not like this is urgent or anything so enabling this by default in 20.03 should be fine, IMHO.
