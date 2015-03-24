From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `buildPythonPackage` does not seem to propagate inputs passed via directory
Date: Tue, 24 Mar 2015 09:13:35 +0000
Message-ID: <6955.c85413345@nixpkgs.nixlore.dev>
In-Reply-To: <6955@nixpkgs.nixlore.dev>
References: <6955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6955#issuecomment-85413345
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You are misunderstanding nix-shell: it gives you an environment for building pandas, not for using it.
