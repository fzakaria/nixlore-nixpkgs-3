From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `python38.pkgs.gst-python` does not link.
Date: Tue, 09 Jun 2020 01:41:40 +0000
Message-ID: <82974.c640977501@nixpkgs.nixlore.dev>
In-Reply-To: <82974@nixpkgs.nixlore.dev>
References: <82974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/82974#issuecomment-640977501
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Possibly, we need to cherry-pick https://gitlab.freedesktop.org/gstreamer/gst-python/-/merge_requests/29
