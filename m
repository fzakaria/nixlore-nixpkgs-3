From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luigi: enable local modules discovery
Date: Tue, 18 Dec 2018 16:55:33 +0000
Message-ID: <51901.c448291275@nixpkgs.nixlore.dev>
In-Reply-To: <51901@nixpkgs.nixlore.dev>
References: <51901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51901#issuecomment-448291275
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The difference might be however that `PYTHONPATH` in our case would always contain a value, making the upstream documentation invalid (i.e. PYTHONPATH="" ... has no effect).
