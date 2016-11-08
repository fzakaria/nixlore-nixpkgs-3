From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tpacpi-bat: init at 3.0
Date: Tue, 08 Nov 2016 01:45:55 +0000
Message-ID: <20213.c259020977@nixpkgs.nixlore.dev>
In-Reply-To: <20213@nixpkgs.nixlore.dev>
References: <20213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20213#issuecomment-259020977
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pushed fixes some other things I found. You should use a version in the derivation name and fetchFromGitHub only fetches the tarball provided by Github instead of the git repository.
