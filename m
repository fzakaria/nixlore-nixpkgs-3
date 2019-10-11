From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium: 77.0.3865.90 -> 77.0.3865.120
Date: Fri, 11 Oct 2019 20:42:40 +0000
Message-ID: <70943.c541217109@nixpkgs.nixlore.dev>
In-Reply-To: <70943@nixpkgs.nixlore.dev>
References: <70943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70943#issuecomment-541217109
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Works for me.
Pushed to [master](https://github.com/NixOS/nixpkgs/commit/f45798e544c6fc7dc9fe5494330d98406687fa85) and [release-19.09](https://github.com/NixOS/nixpkgs/commit/d548264df9e89bd71a7d987ab5dbd5128e717313)

Heads up @domenkozar, this disables jumbo build. Ninja now builds > 36000 targets.
cc @taktoa @Ericson2314
