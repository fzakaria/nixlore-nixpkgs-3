From: "backuitist" <backuitist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pants: 1.5.0 -> 1.6.0
Date: Tue, 22 May 2018 18:01:54 +0000
Message-ID: <40403.c391085369@nixpkgs.nixlore.dev>
In-Reply-To: <40403@nixpkgs.nixlore.dev>
References: <40403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40403#issuecomment-391085369
X-GitHub-Login: backuitist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, I'm on Linux. That native_engine.so file is created in a (different) temporary directory for every call to pants and is deleted when the program returns.
