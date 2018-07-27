From: "Enzime" <Enzime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpv: patch shebang for macOS
Date: Fri, 27 Jul 2018 11:40:07 +0000
Message-ID: <44147.c408394001@nixpkgs.nixlore.dev>
In-Reply-To: <44147@nixpkgs.nixlore.dev>
References: <44147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44147#issuecomment-408394001
X-GitHub-Login: Enzime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The issue doesn't have to do with `version.sh`, it has to do with getting the swift compiler name from the environment variable which returns `[]` as there is no Swift in the build environment currently.

You can check this by running `waf -v build`.
