From: "Peter3579" <Peter3579@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.slycot: init at 0.7.1
Date: Sat, 25 Oct 2025 16:37:42 +0000
Message-ID: <421765.c3446886861@nixpkgs.nixlore.dev>
In-Reply-To: <421765@nixpkgs.nixlore.dev>
References: <421765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421765#issuecomment-3446886861
X-GitHub-Login: Peter3579
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20251025163742.PQVic0hFKZZoKaLMk9_s072eiR4zoY2GnIwmGmOaFfk@z>

4 tests fail which should not. I raised an issue upstream: https://github.com/python-control/Slycot/issues/251
Proceeding with these test-fails and installing slycot will cause 170 tests to fail in the control package.

Any ideas how to fix this are welcome.
