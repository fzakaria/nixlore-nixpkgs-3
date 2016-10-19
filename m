From: "Ralith" <Ralith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-synapse: Pass required --report-stats opt
Date: Wed, 19 Oct 2016 08:08:32 +0000
Message-ID: <19591.c254743570@nixpkgs.nixlore.dev>
In-Reply-To: <19591@nixpkgs.nixlore.dev>
References: <19591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19591#issuecomment-254743570
X-GitHub-Login: Ralith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@grahamc Sounds like a good plan to me. It looks like it was a misdiagnosis, and @eqyiel seems to be on top of the real issue. We likely haven't encountered this before because most users tend to explicitly configure real SSL certs from the start.
