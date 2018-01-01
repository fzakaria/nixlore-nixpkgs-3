From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] WIP: add gnome3.gnome-builder
Date: Mon, 01 Jan 2018 17:13:13 +0000
Message-ID: <33270.c354664341@nixpkgs.nixlore.dev>
In-Reply-To: <33270@nixpkgs.nixlore.dev>
References: <33270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33270#issuecomment-354664341
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The typelib path is supposed to be addressed by https://github.com/NixOS/nixpkgs/commit/1dba3c06eb97723dfb9a63bb211676ab6c283228 but it only works when typelibdir is an absolute path. This is how I fixed it in polari: https://gitlab.gnome.org/GNOME/polari/merge_requests/15
