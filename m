From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gstreamer: re-enable auto_features
Date: Fri, 21 Jun 2019 23:10:00 +0000
Message-ID: <63637.c504600195@nixpkgs.nixlore.dev>
In-Reply-To: <63637@nixpkgs.nixlore.dev>
References: <63637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63637#issuecomment-504600195
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you also move the `libunwind` back to `isLinux` section.
And drop it from legacy `gstreamer`.
