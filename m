From: "CoderDayton" <CoderDayton@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nightcap: init at 0.7.0
Date: Sat, 05 Dec 2026 09:54:55 +0000
Message-ID: <595036.c7436044283@nixpkgs.nixlore.dev>
In-Reply-To: <595036@nixpkgs.nixlore.dev>
References: <595036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595036#issuecomment-7436044283
X-GitHub-Login: CoderDayton
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261205095455.07xWhacVXG9J9OWqlXgeYfG5SMVl-Ss9N6b_J8PhXt4@z>

The mocktail subdirectory is hardcoded (MOCKTAIL_INSTALL_RUNTIME_DIR in CMakeLists.txt, and the RPATH points at it), so $out/libexec/mocktail is expected. Both relicensing consents are in now, so it should be fine to take it out of draft.
