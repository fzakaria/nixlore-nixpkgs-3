From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Show that we have patches in version?
Date: Mon, 11 Nov 2019 18:31:55 +0000
Message-ID: <73228.c552559881@nixpkgs.nixlore.dev>
In-Reply-To: <73228@nixpkgs.nixlore.dev>
References: <73228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73228#issuecomment-552559881
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jtojnar sure, when packages are configured declaratively, the version present in the current nixpkgs channel is used. but what about imperative package updates? do we need a higher version, so the package get's updated or could it have basically the same version and still update, e.g. when a patch was added?
