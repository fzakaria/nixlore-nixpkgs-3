From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nomad: 0.8.7 -> 0.9.3
Date: Sun, 30 Jun 2019 10:52:23 +0000
Message-ID: <63854.c507026569@nixpkgs.nixlore.dev>
In-Reply-To: <63854@nixpkgs.nixlore.dev>
References: <63854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63854#issuecomment-507026569
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Getting NVIDIA to work should be possible. We could add `nvidia_x11` as an optional dependency and do some `patchelf`'ing. However We could also merge as is, and document somewhere that we lack NVIDIA support.
