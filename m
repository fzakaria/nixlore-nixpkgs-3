From: "abkein" <abkein@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.gradio: disable some more flaky tests
Date: Mon, 28 Dec 2026 13:34:29 +0000
Message-ID: <608304.c8151982996@nixpkgs.nixlore.dev>
In-Reply-To: <608304@nixpkgs.nixlore.dev>
References: <608304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608304#issuecomment-8151982996
X-GitHub-Login: abkein
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I mean, you could have at least left a comment to remove those lines after (https://github.com/FFmpeg/FFmpeg/commit/c31a781412a3aa801cc0997ba001177f258f4d80) somehow will happen to be here, instead of "Flaky, unknown reason".
They'll stay there forever this way.
