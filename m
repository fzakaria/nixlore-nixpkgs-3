From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs-source-code: init at 1.0.0
Date: Tue, 26 Jul 2016 12:59:08 +0000
Message-ID: <17273.c235259417@nixpkgs.nixlore.dev>
In-Reply-To: <17273@nixpkgs.nixlore.dev>
References: <17273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17273#issuecomment-235259417
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One thing I find a little unfortunate is that you have to re-compile the package to take advantage of a change that has no implications for the actual build artefact (apart from retaining a reference to the source). What if the sources were a separate derivation or we added a "dev" output or similar?
