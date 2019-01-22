From: "robinp" <robinp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add gzip and gnutar to default bazel-bash tools.
Date: Tue, 22 Jan 2019 12:28:28 +0000
Message-ID: <54459.c456382261@nixpkgs.nixlore.dev>
In-Reply-To: <54459@nixpkgs.nixlore.dev>
References: <54459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54459#issuecomment-456382261
X-GitHub-Login: robinp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ivegotasthma Good you ask, I added a test, also cleaned up the other test a bit. Could you take a look on the changes, as well try the local test command mentioned? I don't expect it to behave differently, but who knows.

By the way, why are these tests in passthru? Are they executed by some integration tool?
