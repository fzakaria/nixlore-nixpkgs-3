From: "kampfschlaefer" <kampfschlaefer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] containers module: Add readOnly and tmpfs options
Date: Sat, 19 Nov 2016 10:04:54 +0000
Message-ID: <20544.c261704901@nixpkgs.nixlore.dev>
In-Reply-To: <20544@nixpkgs.nixlore.dev>
References: <20544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20544#issuecomment-261704901
X-GitHub-Login: kampfschlaefer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Dear @kampka,

please add a test (or tests) for this so we don't break this feature in the future. You can take a look at the container-network tests for inspiration.
