From: "juanqp07" <juanqp07@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] nori, nori-cli: init at 1.3.5
Date: Tue, 15 Dec 2026 09:40:45 +0000
Message-ID: <585652.c7730392653@nixpkgs.nixlore.dev>
In-Reply-To: <585652@nixpkgs.nixlore.dev>
References: <585652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585652#issuecomment-7730392653
X-GitHub-Login: juanqp07
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261215094045.DkyoEUnAT-gvMAOvEe3aQKRqD7q_hmx4KT3LNsIC4uU@z>

Thanks for the suggestion @ToasterUwU!

I've updated both packages to upstream v1.3.5 and switched them to `rustPlatform.buildRustPackage`, building from the upstream Rust workspace instead of using the AppImage or an FHS environment.

The desktop package still uses the pinned prebuilt Skia binary archive for x86_64-linux, while the Nori application itself is built from source. `nori-cli` is also built from source.

I've requested OfBorg builds for both packages. The jobs have been queued, and I'll update the PR once the build results are available.

Thanks again for the feedback!
