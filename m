From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] garmin-uploader: init at version 1.0.1
Date: Sun, 12 Feb 2017 20:27:40 +0000
Message-ID: <22712.c279246018@nixpkgs.nixlore.dev>
In-Reply-To: <22712@nixpkgs.nixlore.dev>
References: <22712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22712#issuecomment-279246018
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since this is an application and not a Python library it should be placed into the directory structure like any other application. For example, it could go into `pkgs/applications/misc/garmin-uploader/default.nix`.
