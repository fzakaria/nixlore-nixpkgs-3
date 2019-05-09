From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python: wrapPythonPrograms should not add (propagated) build inputs to wrappers
Date: Thu, 09 May 2019 05:58:36 +0000
Message-ID: <24128.c490754724@nixpkgs.nixlore.dev>
In-Reply-To: <24128@nixpkgs.nixlore.dev>
References: <24128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24128#issuecomment-490754724
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If this change is made, the Python section should have documentation that explains how you are meant to add dependencies that expose CLI executables on PATH to build environment (usable in nix-shell) or runtime environment (your own Python scripts calling other executables) or both.
