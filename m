From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.GitPython: set path to git executable
Date: Mon, 11 Jun 2018 15:20:19 +0000
Message-ID: <41844.c396281609@nixpkgs.nixlore.dev>
In-Reply-To: <41844@nixpkgs.nixlore.dev>
References: <41844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41844#issuecomment-396281609
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note this effectively disables reading from `GIT_PYTHON_GIT_EXECUTABLE`.
Not sure if we want to keep that behaviour and write a patch instead that does both. Calling `refresh()` with a custom path is still possible, too.
