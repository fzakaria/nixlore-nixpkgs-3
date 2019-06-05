From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mopidy-youtube can't find opus codec
Date: Wed, 05 Jun 2019 13:34:20 +0000
Message-ID: <31870.c499085000@nixpkgs.nixlore.dev>
In-Reply-To: <31870@nixpkgs.nixlore.dev>
References: <31870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31870#issuecomment-499085000
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You would need to add `gst-plugins-bad` to `mopidy`, not `mopidy-youtube`. The issue was most likely fixed by https://github.com/NixOS/nixpkgs/pull/24688.
