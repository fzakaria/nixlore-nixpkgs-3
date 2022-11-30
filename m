From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS: warn if new release is out
Date: Wed, 30 Nov 2022 16:57:56 +0000
Message-ID: <20182.c1332466423@nixpkgs.nixlore.dev>
In-Reply-To: <20182@nixpkgs.nixlore.dev>
References: <20182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20182#issuecomment-1332466423
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We could even go as far as aborting eval and requiring a specific option to be set to allow the build despite the EOL channel but I don't think that's necessary.
