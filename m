From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulnerability roundup 79: gnome-font-viewer-3.34.0: 1 advisory
Date: Sat, 30 Jan 2021 19:43:34 +0000
Message-ID: <75977.c770270277@nixpkgs.nixlore.dev>
In-Reply-To: <75977@nixpkgs.nixlore.dev>
References: <75977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75977#issuecomment-770270277
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks non-trivial to backport. Perhaps we should just switch to master. Curiously, we already have the [fix in `sushi`](https://gitlab.gnome.org/GNOME/sushi/-/commit/74e95963bd088b62f4f1de381c1e3ce45bbd5615).
